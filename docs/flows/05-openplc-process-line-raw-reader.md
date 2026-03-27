# 第 05 章：OpenPLC Process Line Raw Reader

对应 flow：[`flows/05-openplc-process-line-raw-reader.json`](../../flows/05-openplc-process-line-raw-reader.json)

## 这章要解决什么问题

从这一章开始，学习重心从“单点温度”升级为“过程线多变量”。你需要先看清楚一次读多个寄存器时，原始数组是如何被拆解成业务字段的。

## 前置知识

建议先完成：

- [`04-openplc-auto-temperature-reader.md`](./04-openplc-auto-temperature-reader.md)

## 本章使用的服务与地址

- `openplc-process`
  Web UI：`http://localhost:8082`
  Modbus/TCP：`localhost:5022`
- `node-red`
  Web UI：`http://localhost:1880`

## 数据链路怎么流动

1. 点击 `Start` 后，每 5 秒读取 `%MW0-%MW2`。
2. 拿到返回数组。
3. 把数组按顺序拆成 `temperature`、`pressure`、`motor_running`。
4. 直接输出到 Debug。

这一章仍然故意不急着谈 MQTT。先把“原始数组如何变成业务字段”看明白，再谈建模。

## 关键寄存器

- `%MW0 -> 1024 -> temperature`
- `%MW1 -> 1025 -> pressure`
- `%MW2 -> 1026 -> motor_running`

## 如何操作

1. 打开 `05 OpenPLC Process Line Raw Reader`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 `Mapped process values`。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- `temperature` 和 `pressure` 会一起变化。
- `pressure` 与 `temperature` 存在固定逻辑关系。
- 当温度达到阈值后，`motor_running` 变为 `false`。
- 点击 `Start` 后开始轮询，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 这一章的重点不是“发布消息”，而是“理解寄存器数组”。
- `motor_running` 看起来是布尔语义，但寄存器里本质上仍是数值。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 能把一次多寄存器读取看成一组业务字段，而不是一串无意义数字。
- 知道多点采集时，字段映射是建模前的第一层工作。

## 下一章为什么接着读它

第 06 章会把这组多点数据包装成 telemetry，开始进入更接近业务系统的报文结构。
