# 第 10 章：OpenPLC Gateway Multi-Slave Report

对应 flow：[`flows/10-openplc-gateway-multi-slave-report.json`](../../flows/10-openplc-gateway-multi-slave-report.json)

## 这章要解决什么问题

第 09 章已经建立了网关层级报文的基本心智模型。这一章继续扩展：当一个网关下挂多个逻辑从机时，如何把它们统一聚合进一份报表。

## 前置知识

建议先完成：

- [`09-openplc-gateway-hierarchical-report.md`](./09-openplc-gateway-hierarchical-report.md)

## 本章使用的服务与地址

- `openplc`
  Modbus/TCP：`localhost:5021`
- `openplc-process`
  Modbus/TCP：`localhost:5022`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，从多个数据源读取不同点位。
2. 分别映射到多个逻辑从机。
3. 再由一个网关统一汇总并发布。

## 关键理解

这一章的重点不是“多读几个寄存器”，而是：

- 聚合边界在哪里
- 逻辑从机如何命名和分组
- 一份报表如何同时容纳多个子数据源

## 如何操作

1. 打开 `10 OpenPLC Gateway Multi-Slave Report`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察报文中的多个 `slave` 条目及其各自的传感器数据。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- 一条消息中同时出现多个逻辑从机。
- 每个逻辑从机下又有自己的传感器集合。
- 你会直观看到“单设备消息”和“网关聚合报表”的复杂度差异。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 这一章依然是网关侧逻辑建模，不是 OpenPLC `Slave Devices` 功能教学。
- 如果你还没把第 09 章读清楚，这一章会显得结构过重。
- `Stop` 可能会在当前这一轮双源采集完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解多源数据如何在 MQTT 中按层级聚合表达。
- 为进入 OpenPLC 真实 `Slave Devices` 功能做好语义区分准备。

## 下一章为什么接着读它

从第 11 章开始，教材会正式进入 OpenPLC 后台真实存在的 `Slave Devices` 功能，不再只是逻辑建模。
