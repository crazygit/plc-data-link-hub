# 第 11 章：OpenPLC Slave Device Input Register Reader

对应 flow：[`flows/11-openplc-slave-device-input-register-reader.json`](../../flows/11-openplc-slave-device-input-register-reader.json)

## 这章要解决什么问题

从这一章开始，教材进入 OpenPLC 真实的 `Slave Devices` 功能。重点不再是逻辑上的 `slave` 概念，而是 OpenPLC 作为 Modbus Master，把外部从站映射进自己的地址空间。

## 前置知识

建议先完成：

- [`10-openplc-gateway-multi-slave-report.md`](./10-openplc-gateway-multi-slave-report.md)
- [`../services/openplc.md`](../services/openplc.md) 中 `Slave Devices` 章节

## 本章使用的服务与地址

- `openplc`
  Web UI：`http://localhost:8081`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`

## 数据链路怎么流动

1. OpenPLC 启动时会默认预置一个指向仓库内 `modbus` 服务的 `Slave Devices` 映射。
2. 仓库内 `modbus` 服务会默认把 `Input Register 0-2` 预置成 `11`、`22`、`33`。
3. OpenPLC 把这 3 个输入寄存器映射到 `%IW100-%IW102`。
4. 点击 `Read once` 后，Node-RED 只读取一次这些地址。
5. 把读到的结果输出到 Debug。

默认预置项里的从机地址使用仓库固定的 `modbus` 容器 IP：`172.28.0.5:5020`。

## 初始值从哪里来

第 11 章里默认读到的 `11 / 22 / 33`，不是 OpenPLC 程序自己算出来的，也不是你在页面里手工输入的。

它们来自仓库给 `modbus` 模拟从机预置的输入寄存器初始值，配置文件在：

- [`scripts/modbus-server.json`](../../scripts/modbus-server.json)

当前默认配置等价于：

- 从机 `IR0 = 11`
- 从机 `IR1 = 22`
- 从机 `IR2 = 33`

然后 OpenPLC 再把这 3 个值映射到：

- `%IW100 = 11`
- `%IW101 = 22`
- `%IW102 = 33`

如果你修改了这份预置文件，需要重新执行：

- `docker compose up -d --force-recreate modbus openplc openplc-seed`

这样新的从机初始值和 OpenPLC 映射配置才会一起生效。

## 关键寄存器

- 重点观察：`%IW100-%IW102`
- 这批地址不是 OpenPLC 自己程序产生的 `%MW0-%MW2`，而是映射进来的从站数据

## 如何操作

1. 先打开 OpenPLC `Slave Devices` 页面，确认能看到默认预置的 `modbus_default_slave`。
2. 如你刚修改过 `docker-compose.yaml` 或重建过环境，先执行一次 `docker compose up -d --force-recreate modbus openplc openplc-seed`，确保默认输入寄存器值和 Slave Device 映射都已生效。
3. 打开 `11 OpenPLC Slave Device Input Register Reader`。
4. 点击 `Deploy`。
5. 点击 `Read once`。
6. 观察输入寄存器映射结果。

## 应该观察什么

- 读到的数据来自映射区，而不是默认程序内部变量。
- 地址从 `100` 段开始，和前面 `%MW0-%MW2` 的学习对象明显不同。
- 仓库内 `modbus` 从机当前预置的源值是 `IR0 = 11`、`IR1 = 22`、`IR2 = 33`；当 OpenPLC 的 `Slave Devices` 映射生效后，应分别体现在 `%IW100-%IW102`。
- 这个 flow 只读一次，便于确认映射是否正确，不再持续刷屏。

## 常见误解或边界

- 这章不是读取 `openplc-process` 默认演示变量。
- 如果你删除了默认预置项，或把 `modbus` 服务换成了别的从站，这章大概率不会再读到 `11/22/33` 这组演示值。
- 这章演示的是“读取映射后的 Input Registers”，不是“向从站写入 Input Registers”；标准 Modbus 里 Input Registers 本来就是只读的。

## 学完这一章后应掌握什么

- 理解 OpenPLC 可以作为“二层网关”去承接外部 Modbus 从站。
- 理解 `%IW100` 这类地址与前面 `%MW0` 的来源不同。

## 下一章为什么接着读它

第 12 章会把这批映射输入寄存器整理成 telemetry，让“真实映射数据”也进入统一消息模型。
