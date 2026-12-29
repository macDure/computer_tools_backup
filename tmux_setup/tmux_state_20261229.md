# 当前 tmux 配置与布局记录

- 记录时间：2026-12-29 10:37 CST（Asia/Shanghai）
- 当前布局快照：session_layout_snapshot/tmux_resurrect_20261229T103742.txt
- pane 可见画面归档：session_layout_snapshot/pane_contents_20261229T103742.tar.gz
- pane 目录明细：tmux_pane_host_paths_20261229.md

## 当前生效配置

| 项目 | 当前值 |
| --- | --- |
| tmux 版本 | tmux 3.4 |
| 配置同步 | 本机 `~/.tmux.conf` 与仓库 `tmux.conf` SHA-256 完全相同 |
| 配置 SHA-256 | `509e128def3dbb662ff16020599a587cfa70a19208d7d4d327e26f7761e7806b` |
| 前缀键 | `C-b` |
| 鼠标与滚轮 | `mouse=on`；pane 历史上限 `history-limit=100000` 行 |
| 外部剪贴板 | server `copy-command=DISPLAY=:1 XAUTHORITY=/run/user/1000/gdm/Xauthority xclip -selection clipboard -i`；`set-clipboard=off` |
| 鼠标拖选 | `MouseDrag1Pane` 交给 tmux copy-mode；释放鼠标时写入 tmux buffer 和系统剪贴板 |
| 配色 | Catppuccin Mocha，已包含在 `tmux.conf` |
| 恢复快照目录 | `~/.local/share/tmux/resurrect` |
| pane 可见画面 | `@resurrect-capture-pane-contents=on`；area=`visible` |
| 自动保存 | tmux-continuum 每 60 分钟保存；配置使用低优先级保存包装脚本 |
| 自动恢复 | `@continuum-restore=on`；`@continuum-boot=on` |
| 登录启动服务 | `tmux.service`：enabled、active |

## 当前布局规模

当前有 **10 个 session、44 个 window、152 个 pane**。各 session 的数量和逐 pane 宿主机目录见 `tmux_pane_host_paths_20261229.md`；精确分割方向、pane 顺序、尺寸和恢复命令以 Resurrect 快照为准。

## 快照核对与恢复边界

快照中的 pane 标识与采集时 live server 的 session/window/pane 编号集合一致；pane 可见画面归档含 152 个 pane 文件。快照记录名称、布局和工作目录，可见画面以静态文本恢复；它不会使断电前的 Codex、SSH 或 Apollo 前台进程继续运行。Codex 对话需按对应会话记录恢复。

快照、目录和 pane 屏幕归档可能包含内部路径、主机地址、命令及对话文本，应只保存在私有代码库。
