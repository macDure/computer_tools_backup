# 本机 USB Wi-Fi 热点

在 mac 用户终端运行以下命令。快捷命令 /home/mac/.local/bin/usb-ap 指向本目录的 usb-ap.sh。

| 命令 | 作用 |
| --- | --- |
| `usb-ap on` | 使用指定的 wlxe0e1a918d281 网卡开启 Mac-AP |
| `usb-ap off` | 关闭 USB 热点，检查网卡回到 managed 客户端模式 |
| `usb-ap status` | 查看配置绑定、当前接口、连接、模式和频率 |

沿用 NetworkManager 的 Mac-AP-5G-USB 配置及原密码，5 GHz 信道 36。热点绑定 wlxe0e1a918d281，保持热点自动连接关闭。若 USB 网卡承担 IPv4 默认路由，先切换上网接口。开启会替换该卡上的普通 Wi-Fi 连接。

先连接内置 Wi-Fi wlp0s20f3 并完成上网认证。usb-ap on 检查 IPv4 公网出口，启动后检查客户端转发路由、DNS 监听和本机 SSH 响应。NetworkManager shared 提供 DHCP、DNS 和 NAT。出口跟随系统路由，切换网络后用 usb-ap status 复查。启动后检查失败时热点可能仍在运行，用 usb-ap off 关闭。

其他电脑连接 Mac-AP，自动获取 10.42.0.x 地址，网关和 DNS 为 10.42.0.1。打开外部网站验证联网，用 `ssh mac@10.42.0.1` 登录本机，沿用现有 SSH 认证。只向可信设备提供热点密码。

原 mac-ap 命令控制内置网卡，两者使用相同 SSID，避免同时开启。

关闭后可在系统 Wi-Fi 菜单选择网络，或运行 `nmcli --ask device wifi connect "网络名" ifname wlxe0e1a918d281`。换卡后需更新脚本中的 dev。脚本不指定重连哪个网络。

历史配置见 THIS_MACHINE_AP_20261121.md，驱动和创建配置步骤见 INSTALL-5GHZ-AP-NETWORKMANAGER.md。
