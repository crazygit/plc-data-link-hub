# 第 09 章：OpenPLC Gateway Hierarchical Report

对应 flow：[`flows/09-openplc-gateway-hierarchical-report.json`](../../flows/09-openplc-gateway-hierarchical-report.json)

## 这章要解决什么问题

前面几章主要围绕“一个设备发什么消息”。这一章开始切换到“一个网关如何组织下游多个逻辑数据源”的视角。

## 前置知识

建议先完成：

- [`08-openplc-process-line-alarm.md`](./08-openplc-process-line-alarm.md)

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

1. 点击 `Start` 后，Node-RED 从多个数据源采集值。
2. 不再直接以“单设备 telemetry”形式发送。
3. 而是组织成 `gateway -> slaves -> sensors` 的层级 payload。
4. 由网关统一发布周期报表。

## 关键概念

这里的 `slave` 指的是网关侧抽象出来的逻辑从机或逻辑数据源，不等同于 OpenPLC 后台 `Slave Devices` 页面中的真实外部从站。

这章的重点是报文建模，不是现场总线拓扑。

## 如何操作

1. 打开 `09 OpenPLC Gateway Hierarchical Report`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 payload 中的层级结构。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- payload 结构明显比前几章更深。
- 你能看到 gateway、slaves、sensors 之间的从属关系。
- 这份消息更像“周期报表”，而不是单个点位的即时值。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。

## 常见误解或边界

- `slave` 在本章是逻辑建模概念，不是 OpenPLC 菜单里的配置对象。
- 这章的重点是聚合表达，不是点位采集技术本身。
- `Stop` 可能会在当前这一轮采集完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解网关报文和单设备报文的差异。
- 理解层级 payload 适合承载多源聚合结果。

## 下一章为什么接着读它

第 10 章会把这个思路继续扩展成多逻辑从机聚合，让你看到报文规模和组织复杂度如何继续上升。
