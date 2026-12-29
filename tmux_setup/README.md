# tmux 配置、终端剪贴板与代理接入备份

首次整理：2026-09-30（Asia/Shanghai）
本机 tmux 状态更新：2026-12-29（Asia/Shanghai）

本目录合并了原 `tmux_setup_20260916`（tmux 配置与迁移指南）和
`tmux_setup_20260920`（代理自动接入说明与修改快照）。以后 tmux 相关备份统一放在这里。

## tmux 配置与迁移

- [tmux.conf](./tmux.conf)：本机 Ubuntu 24.04/tmux 3.4 配置，包含滚轮历史、系统剪贴板、TUI 鼠标模式下的 tmux 拖选、Catppuccin Mocha 配色、session 自动恢复/登录启动和 pane 可见画面保存；使用 server-level `copy-command` + xclip，并关闭可能冲突的 OSC 52。目标机需按其 `DISPLAY`/`XAUTHORITY` 调整剪贴板命令。
- [tmux.conf.ubuntu20.04](./tmux.conf.ubuntu20.04)：Ubuntu 20.04 的兼容配置，直接向 `copy-pipe-and-cancel` 传入 xclip 命令。
- [install_tmux_config.sh](./install_tmux_config.sh)：自动探测 `copy-command` 支持情况，选择对应配置；备份旧配置，安装低优先级保存包装脚本并重载当前 server。
- [tmux-resurrect-save-low-priority](./tmux-resurrect-save-low-priority)：供 Continuum 定时保存使用，以低 CPU／磁盘优先级运行；手动 `Ctrl-b Ctrl-s` 不受影响。
- [tmux_setup_guide.md](./tmux_setup_guide.md)：完整迁移、使用、验证和排障文档。
- [tmux_state_20261229.md](./tmux_state_20261229.md)：2026-12-29 本机生效配置、自动恢复状态和 pane 布局概要；本机配置与仓库模板一致。
- [tmux_state_20261216.md](./tmux_state_20261216.md)：2026-12-16 历史配置与布局记录。
- [tmux_state_20261209.md](./tmux_state_20261209.md)：2026-12-09 的历史配置与布局记录。
- [tmux_state_20261202.md](./tmux_state_20261202.md)：2026-12-02 的历史配置与布局记录。
- [tmux_pane_host_paths_20261229.md](./tmux_pane_host_paths_20261229.md)：2026-12-29 当前 10 个 session、44 个 window、152 个 pane 的分布、逐 pane 宿主机目录和采集时前台命令。
- [tmux_pane_host_paths_20261216.md](./tmux_pane_host_paths_20261216.md)：2026-12-16 历史 pane 宿主机目录清单。
- [tmux_pane_host_paths_20261209.md](./tmux_pane_host_paths_20261209.md)：2026-12-09 的历史 pane 宿主机目录清单，共 154 个 pane。
- [tmux_pane_host_paths_20261202.md](./tmux_pane_host_paths_20261202.md)：2026-12-02 的历史 pane 宿主机目录清单，共 151 个 pane。
- [tmux_pane_paths_20261111.md](./tmux_pane_paths_20261111.md)：2026-11-11 当前 8 个 session、31 个 window、120 个 pane 的分布和逐 pane 绝对路径清单，附 Codex 恢复 ID。
- [tmux_pane_paths_20261112.md](./tmux_pane_paths_20261112.md)：2026-11-12 当前 9 个 session、33 个 window、128 个 pane 的分布和逐 pane 绝对路径清单，附 Codex 恢复 ID。
- [tmux_pane_paths_20261117.md](./tmux_pane_paths_20261117.md)：2026-11-17 当前 9 个 session、37 个 window、139 个 pane 的分布和逐 pane 绝对路径清单；18 个 Codex pane 中有 16 个对话 ID 可从快照启动命令确认，另 2 个未确认。
- [tmux_pane_paths_20261119.md](./tmux_pane_paths_20261119.md)：2026-11-19 当前 9 个 session、38 个 window、141 个 pane 的分布和逐 pane 绝对路径清单；19 个 Codex pane 中有 16 个对话 ID 可从快照启动命令确认，另 3 个未确认。
- [tmux_pane_host_paths_20261122.md](./tmux_pane_host_paths_20261122.md)：2026-11-22 历史 pane 宿主机目录清单，共 143 个 pane。
- [codex_pane_inventory_20261110.md](./codex_pane_inventory_20261110.md)：2026-11-10 当前运行 Codex 的 16 个 pane 清单，记录 tmux 定位目标、工作目录、任务线索和 10 个从 `codex resume` 启动参数确认的对话 ID。
- tmux-resurrect + tmux-continuum：每 60 分钟以低优先级自动保存 session/window/pane 布局；Linux 用户登录时由 systemd 自动启动 tmux server，并自动恢复最近快照。
- [session_layout_snapshot](./session_layout_snapshot/)：本机最新 Resurrect 布局快照为 2026-12-29 10:37，含 10 个 session、44 个 window、152 个 pane；配套 pane 可见画面一并保存。保留 2026-12-16 及更早历史快照。布局和屏幕归档只应保存在私有代码库；新电脑恢复步骤见迁移指南。
- [ubuntu20.04_local_install_20260916](./ubuntu20.04_local_install_20260916/)：本机 Ubuntu 20.04 的实际安装状态和生效配置备份。
- [catppuccin-mocha-20260930](./catppuccin-mocha-20260930/README.md)：独立配色片段及 iTerm2 配色资源；主 `tmux.conf` 已包含本机 tmux 配色，Ubuntu 20.04 兼容配置不包含不兼容的配色选项。

## 终端代理自动接入

- [auto_proxy_startup_guide.md](./auto_proxy_startup_guide.md)：普通终端和 tmux shell 的代理检查、配置、验证与回滚说明。
- [proxy_env.sh.before-auto-system-proxy](./proxy_env.sh.before-auto-system-proxy)：代理自动管理改动前的脚本快照。
- [proxy_env.sh.after-auto-system-proxy](./proxy_env.sh.after-auto-system-proxy)：代理自动管理改动后的脚本快照。

代理 helper 的实际安装位置及 `.bashrc` 加载配置不在本目录内；换电脑时按代理指南检查并迁移对应文件，不要把快照误当成已安装配置。

快速安装：

```bash
bash install_tmux_config.sh
```

脚本会自动选择 Ubuntu 24.04/较新 tmux 配置或 Ubuntu 20.04 兼容配置。安装前请阅读文档中的 `DISPLAY`/`XAUTHORITY` 核对说明；这两个值可能随电脑或图形会话改变。
