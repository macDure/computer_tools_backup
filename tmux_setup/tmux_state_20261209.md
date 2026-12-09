# 当前 tmux 配置与布局记录

- 记录时间：2026-12-09 10:09:24 CST（Asia/Shanghai）
- 当前布局快照：session_layout_snapshot/tmux_resurrect_20261209T100550.txt
- pane 可见画面归档：session_layout_snapshot/pane_contents_20261209T100550.tar.gz
- pane 目录明细：tmux_pane_host_paths_20261209.md

## 当前生效配置

| 项目 | 当前值 |
| --- | --- |
| tmux 版本 | tmux 3.4 |
| 配置同步 | 本机 ~/.tmux.conf 与仓库 tmux.conf SHA-256 完全相同 |
| 配置 SHA-256 | 509e128def3dbb662ff16020599a587cfa70a19208d7d4d327e26f7761e7806b |
| 前缀键 | C-b |
| 鼠标与滚轮 | mouse=on；pane 历史上限 history-limit=100000 行 |
| 外部剪贴板 | server copy-command=DISPLAY=:1 XAUTHORITY=/run/user/1000/gdm/Xauthority xclip -selection clipboard -i；set-clipboard=off |
| 鼠标拖选 | tmux.conf 将 MouseDrag1Pane 固定导入 tmux copy-mode；松开鼠标时 copy-pipe-and-cancel 同时写入 tmux buffer 和系统剪贴板 |
| 配色 | Catppuccin Mocha，配置已包含在 tmux.conf |
| 恢复快照目录 | ~/.local/share/tmux/resurrect |
| pane 可见画面 | @resurrect-capture-pane-contents=on；area=visible |
| 自动保存 | tmux-continuum 间隔 60 分钟；低优先级包装脚本 nice 15，支持 ionice 时使用 idle I/O |
| 自动恢复 | @continuum-restore=on；@continuum-boot=on |
| 登录启动服务 | tmux.service is-enabled=enabled；is-active=active |

## 当前布局规模

当前有 **10 个 session、43 个 window、154 个 pane**。各 session 的 window/pane 数量与逐 pane 宿主机目录见 tmux_pane_host_paths_20261209.md；精确分割方向、pane 顺序及布局尺寸以 Resurrect 快照为准。

## 快照和恢复边界

这份快照记录 session/window/pane 名称、布局和工作目录；配套归档记录各 pane 保存时的可见画面。可见画面恢复为静态文本，tmux 不会让断电前的 Codex、SSH 或 Apollo 前台进程继续运行；Codex 对话需用对应 ID 执行 codex resume。

快照、目录和 pane 屏幕归档可能包含内部路径、主机地址、命令及对话文本，应只保存在私有代码库。
