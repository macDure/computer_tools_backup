#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
profile=Mac-AP-5G-USB
fail() { echo "$*" >&2; exit 1; }
case ${1:-} in
    on|off|status) ;;
    *) echo '用法：usb-ap on|off|status'; exit 2 ;;
esac

dev=wlxe0e1a918d281
path=/sys/class/net/$dev
[[ -d $path/phy80211 && -r $path/device/../idVendor &&
   $(<"$path/device/../idVendor") == 0bda && $(<"$path/device/../idProduct") == b812 ]] ||
    fail "未找到指定的 Realtek USB 网卡 $dev"
uuid=$(nmcli -g connection.uuid con show id "$profile")
[[ $uuid =~ ^[0-9a-fA-F-]{36}$ ]] || fail "请检查 $profile 是否唯一"
field() { nmcli -g "$1" con show uuid "$uuid"; }
active() { nmcli -g GENERAL.CON-UUID dev show "$dev"; }
mode() { iw dev "$dev" info | awk '$1=="type"{print $2}'; }
uplink=wlp0s20f3
gateway=10.42.0.1
via_wifi() {
    local route
    route=$(ip -4 route get 1.1.1.1 "$@") || return 1
    [[ " $route " == *" dev $uplink "* ]]
}
check_services() {
    [[ $(nmcli -g IP4.ADDRESS dev show "$dev") == "$gateway/24" ]] || fail "热点地址异常"
    [[ $(<"/proc/sys/net/ipv4/conf/$dev/forwarding") == 1 ]] || fail "热点 IPv4 转发未开启"
    via_wifi from 10.42.0.2 iif "$dev" || fail "客户端公网路由未走 $uplink"
    echo "热点客户端 IPv4 公网路由经 $uplink，网关 $gateway"
    for attempt in {1..10}; do
        if ss -Huln4 | grep -F "$gateway:53 " >/dev/null; then break; fi
        sleep 0.3
    done
    ss -Huln4 | grep -F "$gateway:53 " >/dev/null || fail "热点 DNS 未监听"
    timeout 4 bash -c 'read -r banner < /dev/tcp/10.42.0.1/22 && [[ $banner == SSH-* ]]' ||
        fail "本机热点地址未收到 SSH 响应"
    echo "热点 DNS 已监听，本机 SSH 已响应。客户端登录命令：ssh mac@$gateway"
}
current=$(active)
auto=$(field connection.autoconnect)
case $1 in
    on)
        via_wifi || fail "请先让 $uplink 成为 IPv4 公网出口"
        [[ $(field ipv4.addresses) == "$gateway/24" ]] || fail "请核对热点地址 $gateway/24"
        [[ $(field 802-11-wireless.mode) == ap && $(field ipv4.method) == shared &&
           $(field 802-11-wireless-security.key-mgmt) == wpa-psk ]] || fail "请检查热点模式、共享和加密配置"
        if [[ $current != "$uuid" ]]; then
            [[ $(mode) == managed ]] || fail "$dev 正在使用其他模式"
            if ip -4 route show default dev "$dev" | grep -q .; then
                fail "$dev 正在提供默认路由，请先切换上网接口"
            fi
            nmcli con modify uuid "$uuid" connection.interface-name "$dev" connection.autoconnect no ipv4.never-default yes
            nmcli -w 35 con up uuid "$uuid" ifname "$dev"
        elif [[ $auto != no ]]; then
            nmcli con modify uuid "$uuid" connection.autoconnect no
        fi
        [[ $(active) == "$uuid" && $(mode) == AP ]] || fail "未确认 AP 已启动"
        ;;
    off)
        if [[ $auto != no ]]; then
            nmcli con modify uuid "$uuid" connection.autoconnect no
        fi
        if [[ $current == "$uuid" ]]; then
            nmcli -w 15 con down uuid "$uuid"
        fi
        for attempt in {1..20}; do
            [[ $(mode) == managed ]] && break
            sleep 0.25
        done
        [[ $(mode) == managed ]] || fail "未确认 $dev 已恢复 Wi-Fi 客户端模式"
        ;;
esac
echo "$profile 绑定接口 $(field connection.interface-name)，自动连接 $(field connection.autoconnect)"
nmcli -f GENERAL.DEVICE,GENERAL.STATE,GENERAL.CONNECTION,IP4.ADDRESS dev show "$dev"
iw dev "$dev" info
if [[ $(active) == "$uuid" ]]; then
    echo "USB 热点已开启，正在检查共享和 SSH"
    check_services
fi
