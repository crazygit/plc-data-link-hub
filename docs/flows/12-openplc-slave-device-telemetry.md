# 第 12 章：OpenPLC Slave Device Telemetry

对应 flow：[`flows/12-openplc-slave-device-telemetry.json`](../../flows/12-openplc-slave-device-telemetry.json)

## 这章要解决什么问题

第 11 章已经能读到 `Slave Devices` 映射区数据。这一章要继续回答：这些来自外部从站的值，如何整理成统一的 MQTT telemetry 报文。

## 前置知识

建议先完成：

- [`11-openplc-slave-device-input-register-reader.md`](./11-openplc-slave-device-input-register-reader.md)

## 本章使用的服务与地址

- `openplc`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，Node-RED 读取 `%IW100-%IW102`。
2. 把映射区数据转换成业务字段。
3. 组装为 telemetry payload。
4. 发布到对应 topic。

默认情况下，这 3 个点位来自仓库内 `modbus` 从机预置的源值：

- `%IW100 = 11`
- `%IW101 = 22`
- `%IW102 = 33`

## 关键理解

这一章承接第 06 章，但数据源已经不同：

- 第 06 章的 telemetry 来自 OpenPLC 自己程序变量
- 第 12 章的 telemetry 来自 OpenPLC 挂接的外部从站映射

## 如何操作

1. 打开 `12 OpenPLC Slave Device Telemetry`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 MQTT 中的 payload 结构和字段命名。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- payload 组织方式与前面的 telemetry 一致或相近。
- 但点位来源已经变成 `Slave Devices` 映射区。
- 默认情况下，`payload.points.iw100/iw101/iw102` 应分别对应 `11/22/33`。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 报文结构相似，不代表数据来源相同。
- 这章的价值在于“统一消息模型可以承接不同数据源”。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解采集模型和消息模型是两层东西。
- 理解只要字段语义稳定，不同来源也能统一进 telemetry。

## 下一章为什么接着读它

第 13 章会从“读映射寄存器”升级到“写映射寄存器”，开始进入双向交互验证。
