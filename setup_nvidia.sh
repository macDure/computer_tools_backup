#!/bin/bash
# ThinkPad T14p Gen 3 / Ubuntu 24.04: Intel desktop, NVIDIA PRIME render offload.
set -euo pipefail

policy=/etc/apt/apt.conf.d/99-local-nvidia-driver-no-auto-upgrades
driver_rules=(
    '^nvidia-(driver|dkms|kernel|firmware|compute-utils|utils)-'
    '^libnvidia-(cfg1|common|compute|decode|encode|extra|fbc1|gl)-'
    '^xserver-xorg-video-nvidia-'
    '^linux-(modules|objects|signatures)-nvidia-'
)

fail() {
    echo "$*" >&2
    exit 1
}

check_update_policy() {
    local config rule
    config=$(apt-config dump)
    for rule in "${driver_rules[@]}"; do
        grep -Fxq "Unattended-Upgrade::Package-Blacklist:: \"$rule\";" <<< "$config" ||
            fail "APT 未加载驱动排除规则 $rule，请检查 $policy。"
    done
    echo "已核对 NVIDIA 驱动的 4 条自动更新排除规则。"
}

check_prime_profile() {
    local profile
    profile=$(prime-select query) || fail "无法读取 PRIME 配置，请检查 nvidia-prime。"
    [[ "$profile" == on-demand ]] || fail "当前 PRIME 配置为 $profile，预期为 on-demand。"
    echo "PRIME 配置为 $profile。"
}

verify_renderers() {
    local desktop offload
    [[ -n "${DISPLAY:-}" ]] || fail "请在本机图形桌面的终端中执行验证。"
    command -v glxinfo >/dev/null || fail "缺少 glxinfo，请安装 mesa-utils。"
    nvidia-smi --query-gpu=name,driver_version --format=csv,noheader
    desktop=$(LC_ALL=C glxinfo -B | sed -n 's/^OpenGL renderer string: //p')
    offload=$(LC_ALL=C __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia \
        glxinfo -B | sed -n 's/^OpenGL renderer string: //p')
    echo "默认渲染器为 $desktop"
    echo "按需渲染器为 $offload"
    [[ "$desktop" == *Intel* ]] || fail "默认渲染器未使用 Intel，请核对当前桌面是否已加载新配置。"
    [[ "$offload" == *NVIDIA* ]] || fail "未检测到 NVIDIA 按需渲染，请检查驱动及 PRIME 配置。"
}

if (( $# > 1 )); then
    fail "用法：$0 [--verify]"
elif (( $# == 1 )); then
    case "$1" in
        --verify)
            check_prime_profile
            verify_renderers
            check_update_policy
            exit 0
            ;;
        -h|--help)
            echo "无参数时安装驱动并设置按需模式。使用 --verify 只检查当前配置和渲染器。"
            exit 0
            ;;
        *) fail "用法：$0 [--verify]" ;;
    esac
fi

echo "[1/3] 安装 NVIDIA 595 开源内核模块驱动和显卡验证工具..."
sudo apt-get update
sudo apt-get install -y nvidia-driver-595-open nvidia-prime nvidia-settings mesa-utils

echo "[2/3] 配置 NVIDIA 驱动的自动更新排除规则..."
# Preserve any local edits to an existing policy. Verify the effective APT rules below.
if [[ ! -e "$policy" ]]; then
    {
        echo '// NVIDIA driver updates are installed manually during maintenance.'
        echo '// Other automatic security updates remain enabled.'
        echo 'Unattended-Upgrade::Package-Blacklist {'
        printf '    "%s";\n' "${driver_rules[@]}"
        echo '};'
    } | sudo tee "$policy" >/dev/null
fi
check_update_policy

echo "[3/3] 设置 Intel 核显负责桌面，NVIDIA 独显按需调用..."
# Ubuntu 24.04 may have no PRIME profile yet on a fresh install.
if ! profile=$(prime-select query); then
    [[ ! -e /etc/prime-discrete ]] || fail "无法读取现有 PRIME 配置，已停止切换。"
    profile=unset
fi
if [[ "$profile" != on-demand ]]; then
    sudo prime-select on-demand
fi
check_prime_profile

echo "首次安装或切换模式后，请保存工作并在方便时手动重启。"
echo "重启后在本机桌面终端执行 ./setup_nvidia.sh --verify 进行验证。"
