# 第 02 章：OpenPLC Runtime MQTT Demo

对应 flow：[`flows/02-openplc-runtime-mqtt-demo.json`](../../flows/02-openplc-runtime-mqtt-demo.json)

## 这章要解决什么问题

这一章把第 01 章的最小链路迁移到 OpenPLC。重点不再是“寄存器能不能写”，而是：

- OpenPLC `%MW0` 是什么
- `%MW0` 为什么会映射到 Modbus 地址 `1024`
- 同一个值如何在 PLC 地址、Modbus 地址和 MQTT payload 之间保持一致

## 前置知识

建议先完成：

- [`01-plc-modbus-mqtt-demo.md`](./01-plc-modbus-mqtt-demo.md)

## 本章使用的服务与地址

- `openplc`
  Web UI：`http://localhost:8081`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 手动输入一个温度值。
2. 写入 OpenPLC `%MW0`。
3. 通过 Modbus 地址 `1024` 回读同一个值。
4. 发布到 `openplc/demo/temperature`。
5. 在 Debug 中观察 MQTT 回环结果。

这章的核心不是“新功能更多”，而是第一次让你意识到寄存器背后已经有 PLC 语义。

## 关键寄存器与 topic

- PLC 地址：`%MW0`
- Modbus 地址：`1024`
- MQTT topic：`openplc/demo/temperature`
- 关键字段：`plcAddress`、`address`、`value`

## 如何操作

1. 打开 `02 OpenPLC Runtime MQTT Demo`。
2. 修改 `Write Temperature` 的 `payload`。
3. 点击 `Deploy`。
4. 手动触发写入。
5. 如有需要，打开 OpenPLC `Monitoring` 页面交叉观察。

## 应该观察什么

- `MQTT received` 中能看到 `plcAddress: "%MW0"`。
- `address` 为 `1024`。
- topic 为 `openplc/demo/temperature`。
- 回读值与写入值一致。

## 常见误解或边界

- 这章仍然偏“手动写入”实验，不是自动采集实验。
- 这里先理解地址映射，不要急着把它理解成完整设备模型。
- 如果你对 OpenPLC 页面不熟，先查 [`../services/openplc.md`](../services/openplc.md)。

## 学完这一章后应掌握什么

- 知道 `%MW0` 和 `1024` 是同一份数据的两种视角。
- 知道 PLC 地址语义开始进入链路，但验证方法仍可以很直观。

## 下一章为什么接着读它

第 03 章会把重心从“手动写入回读”切到“周期轮询采集”，这是从演示走向监测的第一步。
