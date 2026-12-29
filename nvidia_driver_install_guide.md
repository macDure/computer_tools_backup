# ThinkPad T14p Gen3 (Ubuntu 24.04) NVIDIA 显卡驱动安装与配置指南

**本机自 2026-12-29 起使用 `on-demand` 模式。** Intel 核显负责桌面渲染和内屏显示，需要独显的应用可单独调用 NVIDIA。已装好驱动的机器直接看第四步和安装后验证，跳过驱动清理及重装。

| 本机实测项目 | 配置 |
|---|---|
| 系统 | Ubuntu 24.04.4 LTS，内核 `7.0.0-42-generic`，GNOME 46 / X11 |
| 核显和内屏 | Intel Arrow Lake-P，`i915`，内屏 `eDP-1`，3072 × 1920，120 Hz |
| 独显和驱动 | GeForce RTX 5050 Laptop GPU，`nvidia-driver-595-open`，595.84 |

同目录独立脚本 `setup_nvidia.sh` 仍会执行 `prime-select nvidia`。**要保留按需模式，请勿直接运行这个旧脚本。** 文末的按需模式脚本示例使用不同的文件名。

---

## 核心问题背景

本机 RTX 5050 Laptop GPU 使用 NVIDIA 开源内核模块。驱动安装和桌面渲染模式可以分别配置。若内核日志出现以下错误，应先检查驱动包。
> `NVRM: installed in this system requires use of the NVIDIA open kernel modules.`

此时运行 `nvidia-smi` 可能提示 `No devices were found`。请按第二步安装带 **`-open`** 后缀的驱动版本。

---

## 安装步骤

### 第一步：清理现有驱动（可选但推荐）

如果系统内已尝试安装过其他版本的 NVIDIA 驱动，建议先彻底清理，避免出现依赖冲突或内核模块冲突。

打开终端执行以下命令：

```bash
sudo apt-get purge -y "*nvidia*"
sudo apt-get autoremove -y
```

### 第二步：更新软件源并安装开源版驱动

1. **更新本地包列表**：
   ```bash
   sudo apt-get update
   ```

2. **安装推荐的开源驱动（以目前推荐的 595 版本为例）**：
   同时安装 `nvidia-prime`（用于显卡切换管理）和 `nvidia-settings`（NVIDIA 控制面板）。
   ```bash
   sudo apt-get install -y nvidia-driver-595-open nvidia-prime nvidia-settings mesa-utils
   ```
   > **提示**：如果您想查看当前系统推荐的最新版本，可以运行 `ubuntu-drivers devices`。如果推荐了其他版本（如 `600-open`），可将上述命令中的 `595-open` 替换为推荐的版本号。

### 第三步：安装后立即禁止 NVIDIA 驱动自动更新（必做）

Ubuntu 的 `unattended-upgrades` 默认会自动安装安全更新；NVIDIA 驱动如果发布在 `noble-security` 中，也会被自动升级。2026-10-10 本机自动更新曾将驱动从 `595.84` 升至 `595.99.02`，但内存中仍运行旧版内核模块，导致 `nvidia-smi` 报 `Driver/library version mismatch`，并使 GPU 容器启动失败。

**每次新装系统后，首次安装 NVIDIA 驱动完成就执行以下配置；本指南的一键脚本已包含此步骤，会在安装成功后自动写入。** 配置持久保存在 `/etc/apt/apt.conf.d/`，不限定 `595` 分支，后续通过 APT 重装驱动或更换驱动分支时仍有效。

```bash
sudo tee /etc/apt/apt.conf.d/99-local-nvidia-driver-no-auto-upgrades > /dev/null <<'EOF'
// NVIDIA driver updates are installed manually during maintenance.
// Other automatic security updates remain enabled.
Unattended-Upgrade::Package-Blacklist {
    "^nvidia-(driver|dkms|kernel|firmware|compute-utils|utils)-";
    "^libnvidia-(cfg1|common|compute|decode|encode|extra|fbc1|gl)-";
    "^xserver-xorg-video-nvidia-";
    "^linux-(modules|objects|signatures)-nvidia-";
};
EOF
```

规则排除 NVIDIA 驱动、配套用户态库、固件和预编译内核模块的自动升级；保留其它系统安全更新，也不排除 `nvidia-container-toolkit`、`libnvidia-container1` 等容器工具。单独排除 `nvidia-driver-595-open` 元包不够，NVML 等组件也必须一起覆盖。

此配置只控制 `unattended-upgrades`，**手动执行 `apt upgrade`、`apt full-upgrade`、`apt install` 仍可能更新驱动**。需要升级时，应在保存工作后的维护窗口手动完成整套驱动更新，并核对内核模块和用户态库版本一致。无需为手动升级临时删除本规则，也无需关闭整个系统的自动安全更新。

官方机制说明：[Ubuntu 自动更新文档](https://ubuntu.com/server/docs/how-to/software/automatic-updates/)。

### 第四步：设置 Intel 核显负责桌面，NVIDIA 独显按需调用

本机原先使用 `nvidia` 模式。一次隔夜合盖唤醒后，Xorg 记录了 `NVIDIA: Wait for channel idle timed out`，并缺少显示设备和键鼠的恢复记录。为降低桌面对独显的依赖，改用 NVIDIA PRIME 按需渲染。此项调整不需要安装桌面扩展。

先在宿主机上查询当前配置。若已经显示 `on-demand`，直接核对下文的实际渲染结果。

```bash
prime-select query
```

从原来的 `nvidia` 模式切换时，执行以下命令并等待 `initramfs` 更新完成。

```bash
sudo prime-select on-demand
prime-select query
```

预期输出为 `on-demand`。这只能确认配置已写入，当前桌面仍可能使用原来的显卡。按第五步手动重启后，再验证两张卡的实际渲染结果。

### 第五步：保存工作后按需手动重启

首次安装驱动或切换显卡模式后，需要安排重启以加载内核模块及图形配置。**先保存所有工作，再由用户手动执行；一键脚本不会自动重启电脑或图形桌面。** 若已有工作尚未保存，留待维护窗口操作：

```bash
sudo reboot
```

---

## 安装后验证

系统重启后，在本机图形桌面的终端中执行以下检查。若找不到 `glxinfo`，执行 `sudo apt-get install mesa-utils`。

### 1. 验证驱动加载状态
```bash
nvidia-smi
```
本机能看到 RTX 5050 Laptop GPU 和驱动 595.84。`nvidia-smi` 能确认独显可用，判断桌面使用哪张卡还需要检查渲染器。

### 2. 验证默认桌面和按需渲染

```bash
prime-select query
echo "$XDG_SESSION_TYPE"
glxinfo -B | grep 'OpenGL renderer string'
__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia \
    glxinfo -B | grep 'OpenGL renderer string'
```

| 命令 | 2026-12-29 重启后实测 |
|---|---|
| `prime-select query` | `on-demand` |
| `echo "$XDG_SESSION_TYPE"` | `x11` |
| 默认运行 `glxinfo` | `Mesa Intel(R) Graphics (ARL)` |
| 指定 NVIDIA 后运行 `glxinfo` | `NVIDIA GeForce RTX 5050 Laptop GPU/PCIe/SSE2` |

要让单个 OpenGL/GLX 应用使用独显，在启动命令前加上两个环境变量即可，无需全局导出。下面以 `mesa-utils` 提供的 `glxgears` 为例，其他应用替换命令末尾的程序名即可。详见 [NVIDIA 595.84 PRIME Render Offload 文档](https://download.nvidia.com/XFree86/Linux-x86_64/595.84/README/primerenderoffload.html)。

```bash
__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia glxgears
```

本机独显位于 `0000:01:00.0`。退出独显应用后，可用以下命令检查运行时电源状态。当天测试中曾观察到 `suspended`。若显示 `active`，说明读取时独显处于活动状态，仍应以上面的双渲染器测试判断按需调用是否生效。

```bash
cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status
```

### 3. 验证合盖唤醒及恢复原模式

先保存工作，分别测试锁屏后合盖和直接合盖。开盖后确认可以正常解锁、键盘和触控板可用、原工作窗口仍在。对照测试前后的内核计数和同一时段的日志。

```bash
grep . /sys/power/suspend_stats/{success,fail}
journalctl -b --since '15 min ago' --no-pager \
    -g 'Lid (closed|opened)|PM: suspend (entry|exit)|got resume for|Wait for channel idle timed out|inhibitor timeout'
```

2026-12-29 切换后完成两次短时睡眠和唤醒，内核计数为成功 2 次、失败 0 次。两次 Xorg 都收到了显示设备和键鼠的恢复通知，原桌面会话保留，未复现 NVIDIA 通道超时。第一轮睡眠前仍出现约 30 秒的 GNOME 锁屏等待。两次短测还不能确认隔夜唤醒和长期稳定性。

**仅在需要恢复原来的 NVIDIA 主渲染模式时**，执行以下命令，保存工作后按第五步手动重启。重启后检查 `prime-select query` 输出 `nvidia`，默认 `glxinfo -B` 显示 NVIDIA。

```bash
sudo prime-select nvidia
```

### 4. 验证驱动自动更新排除规则

```bash
apt-config dump | sed -n '/^Unattended-Upgrade::Package-Blacklist/p; /^APT::Periodic::Unattended-Upgrade/p'
```

应能看到上述四条驱动排除规则。如果系统原本开启自动安全更新，`APT::Periodic::Unattended-Upgrade` 应继续为 `"1"`；本指南只排除驱动，不更改系统原有的其它更新设置。

### 5. 需要恢复驱动自动更新时

仅在明确决定恢复自动升级后，删除本指南创建的单个配置文件：

```bash
sudo rm /etc/apt/apt.conf.d/99-local-nvidia-driver-no-auto-upgrades
```

随后重新运行第 4 项验证，确认这四条规则已消失。删除配置不会立即升级驱动；之后它们会重新参与自动安全更新。本方法没有设置 `apt-mark hold`，因此无需执行 `apt-mark unhold`。

---

## 自动化一键配置脚本

以下示例适用于需要重新安装驱动的同类双显卡机器，另存为 `setup_nvidia_on_demand.sh`。**脚本会清理旧驱动、配置驱动自动更新排除规则并切换为按需模式。** 只切换显卡时跳过脚本，按第四步操作即可。

```bash
#!/bin/bash
set -euo pipefail

echo "=== 开始配置 NVIDIA 驱动、自动更新排除规则及默认显卡 ==="

# 1. 清理冲突
echo "[1/5] 清理旧驱动..."
sudo apt-get purge -y "*nvidia*"
sudo apt-get autoremove -y

# 2. 更新源并安装驱动
echo "[2/5] 安装开源版 NVIDIA 595 驱动..."
sudo apt-get update
sudo apt-get install -y nvidia-driver-595-open nvidia-prime nvidia-settings mesa-utils

# 3. 安装成功后自动禁止驱动自动升级，保留其它系统安全更新
echo "[3/5] 配置 NVIDIA 驱动自动更新排除规则..."
sudo tee /etc/apt/apt.conf.d/99-local-nvidia-driver-no-auto-upgrades > /dev/null <<'EOF'
// NVIDIA driver updates are installed manually during maintenance.
// Other automatic security updates remain enabled.
Unattended-Upgrade::Package-Blacklist {
    "^nvidia-(driver|dkms|kernel|firmware|compute-utils|utils)-";
    "^libnvidia-(cfg1|common|compute|decode|encode|extra|fbc1|gl)-";
    "^xserver-xorg-video-nvidia-";
    "^linux-(modules|objects|signatures)-nvidia-";
};
EOF
apt-config dump | sed -n '/^Unattended-Upgrade::Package-Blacklist/p'

# 4. 设置按需渲染并核对写入结果
echo "[4/5] 设置 Intel 核显负责桌面，NVIDIA 独显按需调用..."
sudo prime-select on-demand
if [[ "$(prime-select query)" != on-demand ]]; then
    echo "未能切换到 on-demand，请检查核显识别和驱动安装情况。" >&2
    exit 1
fi

# 5. 仅提示用户，不执行重启或图形桌面重启
echo "[5/5] 配置完成，NVIDIA 驱动自动升级已禁用！"
echo "=========================================================="
echo "请先保存所有工作，再在维护窗口手动重启以应用更改: sudo reboot"
echo "重启后请按安装后验证步骤分别检查 Intel 和 NVIDIA 渲染器。"
echo "=========================================================="
```

**执行脚本方法**：
```bash
chmod +x setup_nvidia_on_demand.sh
./setup_nvidia_on_demand.sh
```
