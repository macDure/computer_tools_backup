#!/usr/bin/env bash
set -Eeuo pipefail

# Toggle only the saved Intel Mac-AP NetworkManager profile.
# This script does not stop or restart v2rayN/Xray or NetworkManager.
readonly CONNECTION="Mac-AP"
readonly IFACE="wlp0s20f3"
readonly EXPECTED_SSID="Mac-AP"
readonly UPSTREAM_IFACE="enp0s31f6"
readonly IW_BIN="${HOME}/.local/bin/iw"

usage() {
    cat <<'EOF'
用法：mac-ap.sh on|off|status

  on      确认有线网在线后开启热点；热点保持手动启动
  off     关闭 Mac-AP，并确保它不会自动连接
  status  查看热点连接状态
EOF
}

check_wired_uplink() {
    local state carrier route

    if [[ ! -r "/sys/class/net/${UPSTREAM_IFACE}/carrier" ]]; then
        echo "拒绝开启 Mac-AP：找不到有线接口 ${UPSTREAM_IFACE}。" >&2
        exit 1
    fi

    carrier="$(<"/sys/class/net/${UPSTREAM_IFACE}/carrier")"
    state="$(nmcli -g GENERAL.STATE device show "$UPSTREAM_IFACE" 2>/dev/null || true)"
    route="$(ip -4 route show default dev "$UPSTREAM_IFACE" 2>/dev/null || true)"

    if [[ "$carrier" != "1" || "$state" != "100 (connected)" || -z "$route" ]]; then
        echo "拒绝开启 Mac-AP：有线网 ${UPSTREAM_IFACE} 未就绪。" >&2
        echo "检查结果：carrier=${carrier:-unknown}，NetworkManager=${state:-unknown}，IPv4默认路由=$([[ -n "$route" ]] && echo 有 || echo 无)" >&2
        echo "请先接入并连通有线网络，再执行 mac-ap on。热点保持关闭。" >&2
        exit 1
    fi

    echo "有线上游已就绪：${UPSTREAM_IFACE}（carrier=1，NetworkManager 已连接，有 IPv4 默认路由）。"
}

check_profile() {
    local actual
    if ! nmcli connection show "$CONNECTION" >/dev/null 2>&1; then
        echo "找不到 NetworkManager 配置：$CONNECTION" >&2
        exit 1
    fi

    actual="$(nmcli -g connection.interface-name connection show "$CONNECTION")"
    if [[ "$actual" != "$IFACE" ]]; then
        echo "安全检查失败：$CONNECTION 绑定到 '$actual'，预期为 '$IFACE'。未做更改。" >&2
        exit 1
    fi

    actual="$(nmcli -g 802-11-wireless.ssid connection show "$CONNECTION")"
    if [[ "$actual" != "$EXPECTED_SSID" ]]; then
        echo "安全检查失败：$CONNECTION 的 SSID 为 '$actual'，预期为 '$EXPECTED_SSID'。未做更改。" >&2
        exit 1
    fi

    actual="$(nmcli -g 802-11-wireless.mode connection show "$CONNECTION")"
    if [[ "$actual" != "ap" ]]; then
        echo "安全检查失败：$CONNECTION 不是 AP 配置。未做更改。" >&2
        exit 1
    fi
}

show_status() {
    echo "热点配置：$CONNECTION（$EXPECTED_SSID，接口 $IFACE）"
    echo "热点自动连接：$(nmcli -g connection.autoconnect connection show "$CONNECTION")"
    if nmcli -t -f NAME connection show --active | grep -Fqx "$CONNECTION"; then
        echo "Mac-AP 当前状态：已开启"
    else
        echo "Mac-AP 当前状态：未开启"
    fi
    nmcli -f GENERAL.DEVICE,GENERAL.STATE,GENERAL.CONNECTION,IP4.ADDRESS device show "$IFACE"
    echo "有线接口 ${UPSTREAM_IFACE}：$(nmcli -g GENERAL.STATE device show "$UPSTREAM_IFACE" 2>/dev/null || echo unavailable)"
    if [[ -x "$IW_BIN" ]]; then
        "$IW_BIN" dev "$IFACE" info 2>/dev/null \
            | grep -E '^(Interface |[[:space:]]*type |[[:space:]]*channel )' || true
    fi
}

case "${1:-}" in
    on)
        check_profile
        # Keep AP activation manual; only the user invoking this command can start it.
        nmcli connection modify "$CONNECTION" connection.autoconnect no
        check_wired_uplink
        nmcli radio wifi on
        nmcli connection up id "$CONNECTION" ifname "$IFACE"
        echo "Mac-AP 已手动开启；自动连接仍关闭。"
        show_status
        ;;
    off)
        check_profile
        nmcli connection modify "$CONNECTION" connection.autoconnect no
        if nmcli -t -f NAME connection show --active | grep -Fqx "$CONNECTION"; then
            nmcli connection down id "$CONNECTION"
        fi
        echo "Mac-AP 已关闭；该热点不会自行重新连接。无线电开关和其他网络配置保持原样。"
        ;;
    status)
        show_status
        ;;
    -h|--help|help)
        usage
        ;;
    *)
        usage >&2
        exit 2
        ;;
esac
