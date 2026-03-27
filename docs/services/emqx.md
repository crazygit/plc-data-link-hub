# EMQX 使用说明

## 1. 服务定位

`emqx` 是本项目里的 MQTT broker。它不负责 PLC 采集或地址映射，主要负责两件事：

- 接收 Node-RED flow 发布的 MQTT 消息
- 为 `mqtt in` 节点和可选的 Dashboard 观察提供统一入口

如果你只想验证教学主线，优先看 Node-RED 里的 `MQTT received` 调试节点即可；Dashboard 更适合做补充观察。

## 2. 访问方式

- MQTT：`localhost:1883`
- MQTT over TLS：`localhost:8883`
- Dashboard：`http://localhost:18083` 默认用户名密码(`admin`/`public`)

在 Docker Compose 网络内部，Node-RED 连接 broker 使用的是服务名 `emqx:1883`。

## 3. 前置依赖与启动验证

前置依赖：

1. 已安装 Docker 和 Docker Compose
2. 在仓库根目录执行过 `docker compose up -d`

启动成功的最小判据：

1. `docker ps` 里能看到 `emqx` 容器处于运行状态
2. 打开 `http://localhost:18083` 能看到 Dashboard 登录页

排障入口：

- `docker compose logs -f emqx`
- 如果 Dashboard 能打开但 flow 没有 MQTT 回环，优先检查 Node-RED 中 MQTT broker 配置是否仍指向 `emqx:1883`

补充说明：

- 本仓库的 `docker-compose.yaml` 没有覆盖 EMQX Dashboard 用户配置，文档不额外承诺自定义账号密码
- 即使你暂时不登录 Dashboard，也不影响完成主线实验

## 4. 最小单独验证

推荐直接复用 [`01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json)。

操作步骤：

1. 打开 `http://localhost:1880`
2. 进入 `01 PLC Modbus MQTT Demo`
3. 点击 `Write Temperature`
4. 观察 `MQTT received`

成功判据：

- `MQTT received` 出现一条新消息
- `payload.value` 与本次读回值一致

如果你需要额外确认 broker 本身可访问，再打开 Dashboard 或查看 `docker compose logs -f emqx`。

## 5. 与教材的关系

以下 flow 都会经过 `emqx`：

- [`01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json)
- [`02-openplc-runtime-mqtt-demo.json`](../../flows/02-openplc-runtime-mqtt-demo.json)
- [`04-openplc-auto-temperature-reader.json`](../../flows/04-openplc-auto-temperature-reader.json)
- [`06-openplc-process-line-telemetry.json`](../../flows/06-openplc-process-line-telemetry.json)
- [`07-openplc-process-line-threshold-monitor.json`](../../flows/07-openplc-process-line-threshold-monitor.json)
- [`08-openplc-process-line-alarm.json`](../../flows/08-openplc-process-line-alarm.json)
- [`09-openplc-gateway-hierarchical-report.json`](../../flows/09-openplc-gateway-hierarchical-report.json)
- [`10-openplc-gateway-multi-slave-report.json`](../../flows/10-openplc-gateway-multi-slave-report.json)
- [`12-openplc-slave-device-telemetry.json`](../../flows/12-openplc-slave-device-telemetry.json)
- [`13-openplc-slave-device-holding-register-writer.json`](../../flows/13-openplc-slave-device-holding-register-writer.json)
