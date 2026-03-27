# modbus-server 使用说明

## 1. 服务定位

`modbus-server` 是本项目里最简单的 Modbus TCP 模拟器。它的作用不是模拟完整 PLC，而是给最基础的“写寄存器 -> 回读 -> MQTT”实验提供一个轻量对端。

在本教材里，它主要用于实验 `01`，让读者先理解 Modbus 写读本身，不引入 OpenPLC 地址映射和 PLC 程序运行逻辑。

## 2. 访问方式

- Modbus/TCP：`localhost:5020`

当前仓库没有给它暴露单独的 Web 管理页面。它的使用入口主要在 Node-RED flow 中。

默认寄存器预置：

- `Input Register 0 = 11`
- `Input Register 1 = 22`
- `Input Register 2 = 33`

这组值主要用于验证 OpenPLC `Slave Devices` 把外部输入寄存器映射到 `%IW100-%IW102` 的过程。

命名说明：

- 教材里把这个角色写成 `modbus-server`
- 在 `docker-compose.yaml` 和容器网络里，它的实际服务名是 `modbus`

因此，如果你在 Node-RED、容器日志或 Docker Compose 里排障，请优先找 `modbus`。

## 3. 它和 OpenPLC 的区别

`modbus-server` 和 `openplc` 的定位不同：

- `modbus-server`：轻量的 Modbus TCP 对端，用来验证协议链路
- `openplc`：PLC Runtime，带程序管理、运行状态、监控页面、用户和设置

因此，`modbus-server` 适合回答“Modbus 写入和回读是否正常”，而 `openplc` 适合回答“程序是否在运行、地址映射是否正确、页面配置是否生效”。

## 4. 前置依赖与启动验证

前置依赖：

1. 已安装 Docker 和 Docker Compose
2. 在仓库根目录执行过 `docker compose up -d`
3. `node-red` 与 `emqx` 也已启动，因为最小验证会经过这两个服务

启动成功的最小判据：

1. `docker ps` 里能看到 `modbus` 容器处于运行状态
2. 打开 `http://localhost:1880` 能看到 Node-RED 页面
3. `01 PLC Modbus MQTT Demo` 可以正常打开

排障入口：

- `docker compose logs -f modbus`
- 如果写入或回读失败，再看 `docker compose logs -f node-red`

## 5. 最小单独验证

推荐复用 [`01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json)。

### 5.1 验证目标

验证这条最小链路已经打通：

`Node-RED -> modbus-server -> Node-RED -> MQTT -> Node-RED`

### 5.2 操作步骤

1. 启动整套环境
2. 打开 `http://localhost:1880`
3. 进入 `01 PLC Modbus MQTT Demo`
4. 点击 `Write Temperature`
5. 观察调试节点：
   - `Write ack`
   - `Read temperature from HR0`
   - `MQTT received`

## 6. 验证成功判据

- 写入回执没有报错
- 从 Holding Register `0` 读回的值与写入值一致
- `MQTT received` 中的 `payload.value` 与读回值一致

如果这里能成功，说明 `modbus-server` 至少在当前教学链路中可以正常使用。

## 7. 适用边界

这份文档只描述当前仓库里可验证的用法，不把 `modbus-server` 写成通用 PLC 平台说明书。

需要注意：

- 它不是 PLC Runtime
- 它不执行 Structured Text 程序
- 它没有 OpenPLC 那样的 Web UI
- 它的验证入口主要在 Node-RED，而不是浏览器
