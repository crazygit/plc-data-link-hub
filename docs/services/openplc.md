# OpenPLC 使用说明

## 1. 服务概览

本仓库里有两个 OpenPLC 实例：

- `openplc`
  - Web UI：`http://localhost:8081`
  - Modbus/TCP：`localhost:5021`
  - 默认程序：`Auto Temperature Demo`
- `openplc-process`
  - Web UI：`http://localhost:8082`
  - Modbus/TCP：`localhost:5022`
  - 默认程序：`Process Line Demo`

默认登录账号：

- 用户名：`openplc`
- 密码：`openplc`

它们在教材里的分工如下：

- `openplc`：单点温度演示，重点说明 `%MW0` 和单点轮询
- `openplc-process`：过程线多变量演示，重点说明 `%MW0/%MW1/%MW2` 的联动

## 1.1 前置依赖与启动验证

前置依赖：

1. 已安装 Docker 和 Docker Compose
2. 在仓库根目录执行过 `docker compose up -d`

启动成功的最小判据：

1. `docker ps` 里能看到 `openplc` 和 `openplc-process` 容器处于运行状态
2. 能打开 `http://localhost:8 081` 和 `http://localhost:8082`
3. 使用 `openplc / openplc` 可以登录
4. `Dashboard` 显示默认程序且状态为 `Running`

排障入口：

- `docker compose logs -f openplc`
- `docker compose logs -f openplc-process`
- 如果页面能打开但寄存器不变化，优先看 `Dashboard` 是否为 `Running`

## 2. 默认程序与当前默认配置

### 2.1 `openplc`

默认程序来自 [`openplc-programs/auto_temperature.st`](../../openplc-programs/auto_temperature.st)。

程序行为：

- `%MW0` 表示温度
- 初始值为 `20`
- 每秒递增 `1`
- 达到 `80` 后回到 `20`

### 2.2 `openplc-process`

默认程序来自 [`openplc-programs/process_line_demo.st`](../../openplc-programs/process_line_demo.st)。

程序行为：

- `%MW0` = `temperature`
- `%MW1` = `pressure`
- `%MW2` = `motor_running`
- `pressure = temperature * 2 + 100`
- `temperature >= 65` 时 `motor_running = 0`

### 2.3 当前实例默认设置

当前运行实例可确认的 Settings 默认值如下：

- `Modbus_port = 502`
- `Dnp3_port = 20000`
- `Enip_port = 44818`
- `Pstorage_polling = disabled`
- `Slave_polling = 100`
- `Slave_timeout = 1000`
- `Start_run_mode = true`

其他当前实例事实：

- 当前 `openplc` 启动后会由 `openplc-seed` 自动补一条默认 `Slave Device`
- 当前 `openplc` 的硬件层为 `blank_linux`

## 3. 菜单总览

OpenPLC 左侧菜单真实路由如下：

- `dashboard`
- `programs`
- `modbus`
- `monitoring`
- `hardware`
- `users`
- `settings`
- `logout`

为了便于学习，可以按重要程度分成三类：

- 教学核心：`Dashboard`、`Programs`、`Monitoring`、`Settings`
- 进阶教学：`Slave Devices`
- 高级/辅助：`Hardware`、`Users`、`Logout`

截图总览见：

![OpenPLC 左侧菜单](../assets/openplc/menu-overview.png)

## 4. Dashboard

截图：

![openplc Dashboard](../assets/openplc/openplc-dashboard.png)

![openplc-process Dashboard](../assets/openplc/openplc-process-dashboard.png)

### 4.1 这个页面做什么

`Dashboard` 是运行态总览页。你会看到：

- `Status`
- `Program`
- `Description`
- `File`
- `Runtime`
- `Runtime Logs`

左侧还有当前运行状态和 `Stop PLC` 按钮。

### 4.2 在教材里何时使用

这是最常用的确认页。每次你完成以下操作后，都应该先回到 `Dashboard` 看状态：

- 切换程序
- 修改设置
- 停止或重新运行 PLC

### 4.3 如何验证是否生效

最小验证：

- `openplc` 上应显示 `Auto Temperature Demo`
- `openplc-process` 上应显示 `Process Line Demo`
- 两者状态应为 `Running`

操作验证：

1. 点击 `Stop PLC`
2. 确认状态不再是 `Running`
3. 再恢复运行
4. 回到 `Dashboard` 确认状态恢复为 `Running`

交叉验证：

- 停止后，Node-RED 或 Modbus/TCP 读取应该失败或停止更新
- 恢复后，读值应再次更新

## 5. Programs

截图：

![Programs页面](../assets/openplc/program-info.png)

### 5.1 这个页面做什么

`Programs` 用来管理 OpenPLC 程序。当前实例支持：

- 查看程序列表
- 进入某个程序详情
- `Launch program`
- `Update program`
- `Remove program`
- 上传新的 `.st` 程序

当前实例中至少可以看到：

- `Blank Program`
- `Auto Temperature Demo` 或 `Process Line Demo`

### 5.2 在教材里何时使用

这个菜单主要用于两类场景：

- 理解当前正在运行的程序到底是什么
- 演示“切换程序后，同样的寄存器地址会呈现不同业务语义”

### 5.3 如何配置和使用

最常见的操作路径：

1. 打开 `Programs`
2. 点击某个程序条目进入详情
3. 点击 `Launch program` 启动它
4. 返回 `Dashboard` 确认当前 Program 已变化

如果你要演示程序切换，推荐使用 [`openplc-programs/program_switch_demo.st`](../../openplc-programs/program_switch_demo.st)。

它的行为和默认程序不同：

- `%MW0` 变成 `mode_code`
- `%MW1` 变成 `tank_level`
- `%MW2` 变成 `high_level_alarm`

### 5.4 如何验证是否生效

最小验证：

- 程序列表里能看到默认程序
- 点进详情页能看到 `Name / Description / File / Date Uploaded`

切换验证：

1. 上传并启动 `program_switch_demo.st`
2. 回到 `Dashboard`
3. 确认 `Program` 与 `File` 已改变
4. 再打开 `Monitoring` 或通过 Modbus 读取 `%MW0-%MW2`
5. 确认其行为不再符合温度/压力模型，而是符合 `program_switch_demo.st`

与仓库配套的验证 flow：

- [`15-openplc-program-switch-verification.json`](../../flows/15-openplc-program-switch-verification.json)

## 6. Slave Devices

截图：

![Slave Devices 空列表](../assets/openplc/slave-devices-empty.png)

![Add Slave Device](../assets/openplc/add-slave-device.png)

### 6.1 这个页面做什么

这个菜单的页面标题是 `Slave Devices`，真实路由是 `modbus`。它表示 OpenPLC 作为 Modbus Master 去挂接外部从站设备。

页面会维护一个 `Slave_dev` 配置表，支持的设备类型包括：

- Arduino Uno / Mega
- ESP32 / ESP8266
- Generic Modbus TCP Device
- Generic Modbus RTU Device

最重要的一点是：外部从站会映射进 OpenPLC 地址区，而且页面明确说明映射从 `100` 开始，也就是：

- `%IX100.0`
- `%IW100`
- `%QX100.0`
- `%QW100`

### 6.2 在教材里何时使用

这是进阶功能。只有在你已经理解了 `openplc` 自己的 `%MW0-%MW2` 之后，才建议开始使用。

它的核心用途是：

- 把 OpenPLC 自己当成一层网关
- 再去读取或写入它挂接的从站设备

### 6.3 当前实例状态

仓库默认的 `openplc` 服务现在会在启动时预置一个 `Slave_dev` 记录，用于把仓库自带的 `modbus` 服务映射进 OpenPLC 地址区。

默认预置项等价于在页面里手工添加：

- `Device Name = modbus_default_slave`
- `Device Type = Generic Modbus TCP Device`
- `Slave ID = 1`
- `IP = 172.28.0.5`
- `Port = 5020`
- `Input Registers`：start `0`，size `3`
- `Holding Registers - Read`：start `0`，size `1`
- `Holding Registers - Write`：start `0`，size `1`

同时，仓库内的 `modbus` 服务默认把 `Input Register 0-2` 预置成 `11`、`22`、`33`，用于给第 `11`、`12` 章提供一组可验证的源值。

如果你清空了 `Slave Devices` 列表，或改用了别的从站服务，再按下面的手工配置步骤重新调整即可。

### 6.4 如何配置和使用

最小操作路径：

1. 打开 `Slave Devices`
2. 如仓库默认预置仍在，你应能直接看到 `modbus_default_slave`
3. 如需手工重建，点击 `Add new device`
4. 选择 `Generic Modbus TCP Device`
5. 按仓库默认环境填写：
   - `Slave ID = 1`
   - `IP = 172.28.0.5`
   - `Port = 5020`
6. 配置寄存器区间：
   - `Input Registers`：start `0`，size `3`
   - `Holding Registers - Write`：start `0`，size `1`
7. 如需在 `Monitoring` 中同时看到写回值，建议也配置 `Holding Registers - Read`：start `0`，size `1`
8. 保存后返回列表，确认出现映射范围

上面的参数对应仓库内的默认教学假设：

- `11`、`12`、`14` 号 flow 会从 `%IW100-%IW102` 读取 3 个输入寄存器
- `13`、`14` 号 flow 会通过 `%QW100` 写入并回读 1 个保持寄存器

如果你没有使用仓库自带的 `modbus` 服务，而是换成了其他从站，至少要保证它提供同样的寄存器区间。

### 6.5 如何验证是否生效

最小验证：

- 页面能打开
- 空列表是正常的
- `Add new device` 可以进入配置页

生效验证：

1. 新增一个 `Generic Modbus TCP Device`
2. 配置 AI / HR read / HR write 区间
3. 保存后确认列表页显示映射地址
4. 再去 `Monitoring` 看 `%IW100-%IW102`、`%QW100`
5. 或者用 Node-RED 交叉验证这些地址

推荐结合这些 flow：

- [`11-openplc-slave-device-input-register-reader.json`](../../flows/11-openplc-slave-device-input-register-reader.json)
- [`13-openplc-slave-device-holding-register-writer.json`](../../flows/13-openplc-slave-device-holding-register-writer.json)
- [`14-openplc-monitoring-cross-check.json`](../../flows/14-openplc-monitoring-cross-check.json)

## 7. Monitoring

截图：

![Monitoring 列表](../assets/openplc/monitoring-list.png)

当前实例里点表详情页没有稳定抓到可点击行，所以这里先保留 `Monitoring` 主页面截图；点详情和 `Force Point Value` 的用法仍以下文说明为准。

如果你的页面版本里行项目不可点击，不要把这当成主线故障；优先完成“列表页看到值变化”和“Node-RED 交叉验证”。

### 7.1 这个页面做什么

`Monitoring` 用来查看运行时点表和点详情。列表中会显示：

- `Point Name`
- `Type`
- `Location`
- `Forced`
- `Value`

页面还支持设置刷新率。点击某个点后，可以进入详情页并使用 `Force Point Value`。

### 7.2 在教材里何时使用

这是理解 OpenPLC 是否真的在执行程序的核心页面。

你应该优先在这里确认：

- `%MW0` 是否真的在变化
- `%MW1/%MW2` 是否符合程序逻辑
- 从站映射点位是否真的进入 `%IW100`、`%QW100`

### 7.3 如何配置和使用

最常见的使用方式：

1. 打开 `Monitoring`
2. 观察点表刷新
3. 点击某个点进入 `Point Details`
4. 如有需要，使用 `Force Point Value`

### 7.4 如何验证是否生效

最小验证：

- `openplc` 上应看到 `%MW0` 类似温度值持续变化
- `openplc-process` 上应看到 `%MW0/%MW1/%MW2` 多变量变化

Force 验证：

1. 打开点详情页
2. 勾选 `Force Point Value`
3. 修改值
4. 返回点表，确认 `Forced` 或数值表现变化
5. 再取消 Force，确认恢复程序控制

如果当前页面版本无法稳定进入点详情页，可以跳过这组 Force 验证，改用 [`14-openplc-monitoring-cross-check.json`](../../flows/14-openplc-monitoring-cross-check.json) 对照 `Monitoring` 列表页中的 `%IW100-%IW102` 和 `%QW100`。

补充说明：

这部分最终应以真实浏览器页面观察为主。如果你通过脚本直接抓 `monitor-update` 时看到空表，不应立即判断功能失效。更稳妥的做法是结合浏览器页面、Node-RED 和 Modbus/TCP 交叉验证。

## 8. Hardware

截图：

![Hardware](../assets/openplc/hardware.png)

### 8.1 这个页面做什么

`Hardware` 用来选择 OpenPLC 的硬件层 driver，并修改自定义硬件层代码。

当前实例的实际 driver 是 `blank_linux`。

页面里可以做两件事：

- 切换 hardware layer
- 编辑 `custom_layer.h`

### 8.2 在教材里何时使用

这个菜单更适合真实硬件接入，不是当前 Docker 教学环境的主线。

### 8.3 如何验证是否生效

最小验证：

- 页面能打开
- 当前 driver 显示为 `blank_linux`
- 页面里能看到自定义代码编辑框和 `Restore Original Code`

不建议把实际切换 driver 作为本教材主线步骤。

## 9. Users

截图：

![Users](../assets/openplc/users.png)

### 9.1 这个页面做什么

`Users` 是 Web 管理用户页面，支持：

- 查看用户列表
- Add user
- Edit user
- Delete user

### 9.2 在教材里何时使用

它与 PLC 数据采集主流程无直接关系，属于辅助管理功能。

### 9.3 如何验证是否生效

最小验证：

- 页面能打开
- 可以看到用户列表
- 可以看到 `Add new user`
- 默认账号能正常登录

可选验证：

- 新增一个测试用户
- 退出并重新登录

## 10. Settings

截图：

![Settings 上半部分](../assets/openplc/settings-top.png)

![Settings 下半部分](../assets/openplc/settings-bottom.png)

### 10.1 这个页面做什么

`Settings` 用来设置运行时通信和轮询参数。当前页面可配置：

- Enable Modbus Server + port
- Enable DNP3 Server + port
- Enable EtherNet/IP Server + port
- Enable Persistent Storage Thread + polling rate
- Start OpenPLC in RUN mode
- Slave polling period
- Slave timeout

保存后，后端会执行运行时重配置。

### 10.2 在教材里何时使用

这是理解“OpenPLC 的 Web 设置会不会真正影响运行态行为”的核心页面。

### 10.3 如何配置和使用

建议优先关注两个教学最直接的设置：

- `Enable Modbus Server`
- `Start OpenPLC in RUN mode`

其次再理解：

- `Slave polling period`
- `Slave timeout`

### 10.4 如何验证是否生效

Modbus Server：

1. 打开 `Settings`
2. 确认当前开启，端口为 `502`
3. 修改端口或关闭后保存
4. 使用 Modbus/TCP 验证旧端口失效或新端口生效

Start RUN mode：

1. 关闭该项并保存
2. 重启容器
3. 确认不再自动进入 `Running`
4. 再启用并重启，确认自动运行恢复

Slave polling / timeout：

- 仅在你已经配置 `Slave Devices` 后再验证
- 可以通过从站响应表现或轮询节奏间接验证

DNP3 / EtherNet/IP / Persistent Storage：

- 当前教材主线不强制做功能验证
- 文档中保留配置说明即可

## 11. Logout

截图：

![Login](../assets/openplc/login.png)

### 11.1 这个页面做什么

`Logout` 用来退出当前 Web 会话。

### 11.2 如何验证是否生效

1. 点击 `Logout`
2. 确认返回登录页
3. 再访问受保护页面时，确认需要重新登录

## 12. 最小验证路径建议

如果你想最小成本地确认 OpenPLC 可用，建议按这个顺序：

1. 打开 `Dashboard`
   确认当前程序和状态正确
2. 打开 `Monitoring`
   确认默认寄存器值在变化
3. 用 Node-RED 跑相关 flow
   - `openplc`：[`02`](../../flows/02-openplc-runtime-mqtt-demo.json)、[`03`](../../flows/03-openplc-single-point-polling-demo.json)、[`04`](../../flows/04-openplc-auto-temperature-reader.json)
   - `openplc-process`：[`05`](../../flows/05-openplc-process-line-raw-reader.json) 到 [`10`](../../flows/10-openplc-gateway-multi-slave-report.json)
4. 打开 `Programs`
   试一次切换程序
5. 回到 `Dashboard` 和 `Monitoring`
   确认程序变化真的体现在寄存器行为上
6. 需要进阶时再配置 `Slave Devices`

## 13. 与仓库示例的对应关系

访问 `openplc` 的 flow 主要包括：

- [`02-openplc-runtime-mqtt-demo.json`](../../flows/02-openplc-runtime-mqtt-demo.json)
- [`03-openplc-single-point-polling-demo.json`](../../flows/03-openplc-single-point-polling-demo.json)
- [`04-openplc-auto-temperature-reader.json`](../../flows/04-openplc-auto-temperature-reader.json)
- [`10-openplc-gateway-multi-slave-report.json`](../../flows/10-openplc-gateway-multi-slave-report.json)

访问 `openplc-process` 的 flow 主要包括：

- [`05-openplc-process-line-raw-reader.json`](../../flows/05-openplc-process-line-raw-reader.json)
- [`06-openplc-process-line-telemetry.json`](../../flows/06-openplc-process-line-telemetry.json)
- [`07-openplc-process-line-threshold-monitor.json`](../../flows/07-openplc-process-line-threshold-monitor.json)
- [`08-openplc-process-line-alarm.json`](../../flows/08-openplc-process-line-alarm.json)
- [`09-openplc-gateway-hierarchical-report.json`](../../flows/09-openplc-gateway-hierarchical-report.json)
- [`10-openplc-gateway-multi-slave-report.json`](../../flows/10-openplc-gateway-multi-slave-report.json)

与 `Slave Devices` 和 `Monitoring` 交叉验证更相关的 flow：

- [`11-openplc-slave-device-input-register-reader.json`](../../flows/11-openplc-slave-device-input-register-reader.json)
- [`12-openplc-slave-device-telemetry.json`](../../flows/12-openplc-slave-device-telemetry.json)
- [`13-openplc-slave-device-holding-register-writer.json`](../../flows/13-openplc-slave-device-holding-register-writer.json)
- [`14-openplc-monitoring-cross-check.json`](../../flows/14-openplc-monitoring-cross-check.json)
- [`15-openplc-program-switch-verification.json`](../../flows/15-openplc-program-switch-verification.json)
