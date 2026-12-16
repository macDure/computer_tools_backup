# tmux pane 宿主机目录清单

- 采集时间：2026-12-16 11:11:32 CST（Asia/Shanghai）
- 配套布局快照：session_layout_snapshot/tmux_resurrect_20261216T110943.txt（2026-12-16 11:09:43）
- 配套可见画面：session_layout_snapshot/pane_contents_20261216T110943.tar.gz
- 当前共 10 个 session、43 个 window、153 个 pane。
- 目录取自 tmux 的 pane_current_path，表示 tmux server 所在宿主机看到的 pane 工作目录。SSH pane 此列仍是本机客户端目录，不是远端目录。
- pane 编号在所属 window 内从 0 开始；为区分同名 window，同时列出 window 编号。前台命令是采集时的 pane_current_command，仅作现场记录。

## Session 分布

| Session | Windows | Panes |
| --- | ---: | ---: |
| 10 | 1 | 1 |
| control | 9 | 31 |
| develop容器 | 5 | 19 |
| fr_max | 2 | 17 |
| other | 9 | 21 |
| other_modules | 6 | 16 |
| planning | 7 | 24 |
| ranger_mini_v3_old | 1 | 7 |
| ranger_mini_v4 | 1 | 6 |
| 榆林车 | 2 | 11 |
| **合计** | **43** | **153** |

## 每个 pane 的宿主机目录

| Session 名称 | Window 名称（编号） | Pane 编号 | 宿主机目录 | 前台命令 |
| --- | --- | ---: | --- | --- |
| 10 | bash（window 0） | 0 | /home/mac/macperson/computer_tools_backup | bash |
| control | control当前功能开发（window 0） | 0 | /home/mac/mkcode/application-core/data/fr_max_car_record | bash |
| control | control当前功能开发（window 0） | 1 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | control当前功能开发（window 0） | 2 | /home/mac/mkcode/apollo_test/application-core | codex |
| control | control当前功能开发（window 0） | 3 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| control | control工具调试-容器1（window 1） | 0 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | control工具调试-容器1（window 1） | 1 | /home/mac/mkcode/application-core | bash |
| control | control工具调试-容器1（window 1） | 2 | /home/mac/control_results | bash |
| control | control工具调试-容器1（window 1） | 3 | /home/mac/mkcode/application-core/data/control_reports | bash |
| control | control工具调试-容器1（window 1） | 4 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | 底盘适配工具开发（window 2） | 0 | /home/mac/mkcode/application-core/modules/control | codex |
| control | 底盘适配工具开发（window 2） | 1 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| control | 底盘适配工具开发（window 2） | 2 | /home/mac/mkcode/application-core/modules/control | bash |
| control | 底盘适配工具开发（window 2） | 3 | /home/mac | bash |
| control | 底盘适配工具开发（window 2） | 4 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| control | control 代码管理（window 3） | 0 | /home/mac | bash |
| control | control 代码管理（window 3） | 1 | /home/mac/mkcode/application-core | bash |
| control | control 代码管理（window 3） | 2 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| control | control 代码管理（window 3） | 3 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | canbus-codex（window 4） | 0 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | canbus-codex（window 4） | 1 | /home/mac/mkcode/apollo_test/application-core/modules/canbus | bash |
| control | canbus-codex（window 4） | 2 | /home/mac/mkcode/apollo_test/application-core/modules/canbus_vehicle | bash |
| control | canbus-codex（window 4） | 3 | /home/mac/mkcode/application-core | bash |
| control | canbus&control流程建设（window 5） | 0 | /home/mac/mkcode/apollo_test/application-core | bash |
| control | canbus&control流程建设（window 5） | 1 | /home/mac | bash |
| control | 车辆标定工具开发（window 6） | 0 | /home/mac/mkcode/application-core/modules/control | bash |
| control | 车辆标定工具开发（window 6） | 1 | /home/mac/mkcode/application-core/modules/control | bash |
| control | 循迹工具（window 7） | 0 | /home/mac/mkcode/application-core/modules/control/tools/record_play | bash |
| control | 循迹工具（window 7） | 1 | /home/mac/mkcode/application-core/modules/control/tools/record_play | bash |
| control | 车辆适配工具重构（window 8） | 0 | /home/mac/mkcode/application-core/modules/vehicle_adapt_tools | bash |
| control | 车辆适配工具重构（window 8） | 1 | /home/mac/mkcode/apollo_test/application-core/modules/vehicle_adapt_tools | bash |
| control | 车辆适配工具重构（window 8） | 2 | /home/mac/mkcode/application-core | codex |
| develop容器 | 本地develop调试多窗口（window 0） | 0 | /home/mac/mkcode/application-core | bash |
| develop容器 | 本地develop调试多窗口（window 0） | 1 | /home/mac/mkcode/application-core | bash |
| develop容器 | 本地develop调试多窗口（window 0） | 2 | /home/mac/mkcode/application-core/data/fr_max_car_record/2026-10-12-14-35-27_middle | bash |
| develop容器 | 本地develop调试多窗口（window 0） | 3 | /home/mac/mkcode/application-core/modules | bash |
| develop容器 | 本地develop调试多窗口（window 0） | 4 | /home/mac/mkcode/application-core/modules/map | bash |
| develop容器 | 本地develop调试多窗口（window 0） | 5 | /home/mac/mkcode/application-core | bash |
| develop容器 | 本地调试数据log多窗口（window 1） | 0 | /home/mac/mkcode/application-core | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 0 | /home/mac/mkcode/apollo_test/application-core | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 1 | /home/mac/mkcode/apollo_test/application-core | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 2 | /home/mac/mkcode/application-core/data | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 3 | /home/mac/mkcode/apollo_test/application-foundation | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 4 | /home/mac | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 5 | /home/mac/mkcode/apollo_test/application-core | bash |
| develop容器 | apollo-test容器多窗口develop（window 2） | 6 | /home/mac/mkcode/apollo_test/application-core/modules | bash |
| develop容器 | A6000服务器容器多窗口调试（window 3） | 0 | /home/mac/mkcode/application-core | bash |
| develop容器 | A6000服务器容器多窗口调试（window 3） | 1 | /home/mac/mkcode/application-core | bash |
| develop容器 | A6000服务器容器多窗口调试（window 3） | 2 | /home/mac/mkcode/application-core | bash |
| develop容器 | A6000服务器容器多窗口调试（window 3） | 3 | /home/mac/mkcode/application-core | bash |
| develop容器 | bash（window 4） | 0 | /home/mac/mkcode/application-core | bash |
| fr_max | ssh多窗口文件处理（window 0） | 0 | /home/mac | bash |
| fr_max | ssh多窗口文件处理（window 0） | 1 | /home/mac/mkcode/application-core/data/fr_max_car_record | bash |
| fr_max | ssh多窗口文件处理（window 0） | 2 | /home/mac | bash |
| fr_max | ssh多窗口文件处理（window 0） | 3 | /home/mac/mkcode/application-core | bash |
| fr_max | ssh多窗口文件处理（window 0） | 4 | /home/mac/mkcode/application-core/profiles/fr_max/modules | bash |
| fr_max | ssh多窗口文件处理（window 0） | 5 | /home/mac/1112/application-core | bash |
| fr_max | ssh多窗口文件处理（window 0） | 6 | /home/mac/mkcode/apollo_test/application-core | bash |
| fr_max | ssh多窗口文件处理（window 0） | 7 | /home/mac/mkcode/application-core/modules/control | bash |
| fr_max | ssh多窗口文件处理（window 0） | 8 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| fr_max | fr_max 多窗口调试（window 1） | 0 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 1 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 2 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 3 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 4 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 5 | /home/mac/mkcode/application-core/modules/planning | bash |
| fr_max | fr_max 多窗口调试（window 1） | 6 | /home/mac | bash |
| fr_max | fr_max 多窗口调试（window 1） | 7 | /home/mac | bash |
| other | codex-tmux配置（window 0） | 0 | /home/mac | codex |
| other | codex-local-shuimu（window 1） | 0 | /home/mac | bash |
| other | codex-local-shuimu（window 1） | 1 | /home/mac/macperson/stock_research_mac | bash |
| other | codex-local-shuimu（window 1） | 2 | /home/mac/macperson/stock_research_mac | bash |
| other | lenovo-ssh（window 2） | 0 | /home/mac | codex |
| other | lenovo-ssh（window 2） | 1 | /home/mac | bash |
| other | lenovo-ssh（window 2） | 2 | /home/mac | bash |
| other | lenovo-ssh（window 2） | 3 | /home/mac | bash |
| other | lenovo-ssh（window 2） | 4 | /home/mac | ssh |
| other | computer_tools_backup（window 3） | 0 | /home/mac/macperson/computer_tools_backup | bash |
| other | computer_tools_backup（window 3） | 1 | /home/mac/macperson/computer_tools_backup | bash |
| other | stock（window 4） | 0 | /home/mac | bash |
| other | stock（window 4） | 1 | /home/mac/macperson/hermes-agent | bash |
| other | stock（window 4） | 2 | /home/mac/macperson/stock | bash |
| other | stock（window 4） | 3 | /home/mac | bash |
| other | 系统问题（window 5） | 0 | /home/mac | bash |
| other | herness（window 6） | 0 | /home/mac/macperson/hermes-agent | codex |
| other | herness（window 6） | 1 | /home/mac/macperson/hermes-agent | bash |
| other | candb++开源软件使用（window 7） | 0 | /home/mac/macperson/DBC-Editor | bash |
| other | candb++开源软件使用（window 7） | 1 | /home/mac/macperson/DBC-Editor | bash |
| other | codex（window 8） | 0 | /home/mac | codex |
| other_modules | dreamview代码管理（window 0） | 0 | /home/mac/mkcode/application-core/modules/dreamview_plus | bash |
| other_modules | dreamview代码管理（window 0） | 1 | /home/mac/mkcode/apollo_test/application-core/modules/dreamview_plus | bash |
| other_modules | dreamview代码管理（window 0） | 2 | /home/mac | bash |
| other_modules | prediction代码管理（window 1） | 0 | /home/mac/mkcode/application-core/modules/prediction (deleted) | bash |
| other_modules | prediction代码管理（window 1） | 1 | /home/mac/mkcode/apollo_test/application-core | bash |
| other_modules | prediction代码管理（window 1） | 2 | /home/mac/mkcode/application-core/modules/map | bash |
| other_modules | canbus代码管理（window 2） | 0 | /home/mac/mkcode/application-core/modules/canbus | bash |
| other_modules | canbus代码管理（window 2） | 1 | /home/mac/mkcode/application-core/modules/canbus_vehicle | bash |
| other_modules | canbus代码管理（window 2） | 2 | /home/mac/mkcode/apollo_test/application-core/modules/canbus | bash |
| other_modules | canbus代码管理（window 2） | 3 | /home/mac/mkcode/apollo_test/application-core/modules/canbus_vehicle | bash |
| other_modules | external_command代码管理（window 3） | 0 | /home/mac/mkcode/application-core/modules/external_command | bash |
| other_modules | external_command代码管理（window 3） | 1 | /home/mac/mkcode/apollo_test/application-core/modules/external_command | bash |
| other_modules | external_command代码管理（window 3） | 2 | /home/mac/mkcode/apollo_test/application-core | bash |
| other_modules | map（window 4） | 0 | /home/mac/mkcode/application-core/modules/map | bash |
| other_modules | common_msg（window 5） | 0 | /home/mac/mkcode/apollo_test/application-core/modules | bash |
| other_modules | common_msg（window 5） | 1 | /home/mac/mkcode/apollo_test/application-foundation | bash |
| planning | codex-planning-ilqr（window 0） | 0 | /home/mac/mkcode/apollo_test/application-core/modules/planning | bash |
| planning | codex-planning-ilqr（window 0） | 1 | /home/mac/mkcode/application-core | codex |
| planning | codex-planning-ilqr（window 0） | 2 | /home/mac | ssh |
| planning | codex-planning-ilqr（window 0） | 3 | /home/mac/mkcode/application-core | ssh |
| planning | codex-planning-ilqr（window 0） | 4 | /home/mac/mkcode/apollo_test/application-core | bash |
| planning | planning实车问题修复（window 1） | 0 | /home/mac/mkcode/apollo_test/application-core/modules/planning | bash |
| planning | planning实车问题修复（window 1） | 1 | /home/mac/mkcode/application-core/modules/planning | codex |
| planning | planning实车问题修复（window 1） | 2 | /home/mac/mkcode/apollo_test/application-core/modules/control | bash |
| planning | planning实车问题修复（window 1） | 3 | /home/mac/mkcode/application-core | bash |
| planning | planning实车问题修复（window 1） | 4 | /home/mac/mkcode/application-core/modules/dreamview_plus | bash |
| planning | codex-planning代码闭环流程（window 2） | 0 | /home/mac/mkcode/application-core | bash |
| planning | codex-planning代码闭环流程（window 2） | 1 | /home/mac/mkcode/application-core | codex |
| planning | planning代码管理（window 3） | 0 | /home/mac/mkcode/application-core | bash |
| planning | planning代码管理（window 3） | 1 | /home/mac/mkcode/application-core/modules/planning | git |
| planning | planning代码管理（window 3） | 2 | /home/mac/mkcode/apollo_test/application-core | bash |
| planning | planning代码管理（window 3） | 3 | /home/mac/mkcode/application-core | bash |
| planning | planning代码管理（window 3） | 4 | /home/mac/mkcode/apollo_test/application-core/modules/planning | bash |
| planning | planning代码管理（window 3） | 5 | /home/mac/mkcode/application-core | bash |
| planning | codex-agy-reference_as_path（window 4） | 0 | /home/mac | bash |
| planning | codex-agy-reference_as_path（window 4） | 1 | /home/mac/mkcode/application-core | bash |
| planning | simulation代码管理（window 5） | 0 | /home/mac/mkcode/application-core | bash |
| planning | simulation代码管理（window 5） | 1 | /home/mac/mkcode/application-core | bash |
| planning | planning-canbus-联动（window 6） | 0 | /home/mac/mkcode/apollo_test/application-core | bash |
| planning | planning-canbus-联动（window 6） | 1 | /home/mac/mkcode/application-core/modules/planning | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 0 | /home/mac | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 1 | /home/mac/mkcode/apollo_test/application-core/modules | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 2 | /home/mac | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 3 | /home/mac | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 4 | /home/mac/mkcode/apollo_test/application-core/profiles/ranger_mini_v3/modules | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 5 | /home/mac/mkcode/apollo_test/application-core/data/ranger_car_record | bash |
| ranger_mini_v3_old | mini_v3多窗口文件管理（window 0） | 6 | /home/mac/mkcode/apollo_test/application-core | bash |
| ranger_mini_v4 | bash（window 0） | 0 | /home/mac | bash |
| ranger_mini_v4 | bash（window 0） | 1 | /home/mac/mkcode/apollo_test/application-core/modules | bash |
| ranger_mini_v4 | bash（window 0） | 2 | /home/mac/mkcode/apollo_test/application-core/profiles/ranger_mini_v3/modules | bash |
| ranger_mini_v4 | bash（window 0） | 3 | /home/mac/mkcode/apollo_test/application-core/data/log | bash |
| ranger_mini_v4 | bash（window 0） | 4 | /home/mac/mkcode/apollo_test/application-core/data/ranger_car_record | bash |
| ranger_mini_v4 | bash（window 0） | 5 | /home/mac | bash |
| 榆林车 | 榆林车代码管理（window 0） | 0 | /home/mac/mkcode/application-core/modules/control | bash |
| 榆林车 | 榆林车代码管理（window 0） | 1 | /home/mac/mkcode/apollo_test/application-core | bash |
| 榆林车 | 榆林车代码管理（window 0） | 2 | /home/mac/mkcode/application-core/modules/planning | bash |
| 榆林车 | 榆林车代码管理（window 0） | 3 | /home/mac/mkcode/apollo_test/application-core/profiles/wlx_5t_001/modules | bash |
| 榆林车 | 榆林车代码管理（window 0） | 4 | /home/mac/mkcode/application-core/data/map_data | bash |
| 榆林车 | 榆林车代码管理（window 0） | 5 | /home/mac/mkcode/application-core/modules/vehicle_adapt_tools | bash |
| 榆林车 | 榆林车代码管理（window 0） | 6 | /home/mac/mkcode/apollo_test/application-core/profiles/wlx_5t_001/modules/planning | bash |
| 榆林车 | 榆林车实车调试（window 1） | 0 | /home/mac | bash |
| 榆林车 | 榆林车实车调试（window 1） | 1 | /home/mac | bash |
| 榆林车 | 榆林车实车调试（window 1） | 2 | /home/mac | bash |
| 榆林车 | 榆林车实车调试（window 1） | 3 | /home/mac | bash |

Codex pane 的对话 ID 未从 pane_current_command 推断；需要恢复对话时，以快照中的启动命令或 Codex 自身记录为准。
