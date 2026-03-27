# 第 04 章：OpenPLC Auto Temperature Reader

对应 flow：[`flows/04-openplc-auto-temperature-reader.json`](../../flows/04-openplc-auto-temperature-reader.json)

## 这章要解决什么问题

第 03 章已经证明单点轮询是通的。这一章要解决的是：如何把持续采集到的单点值，整理成可发布、可订阅、可复用的标准化 MQTT 报文。

## 前置知识

建议先完成：

- [`03-openplc-single-point-polling-demo.md`](./03-openplc-single-point-polling-demo.md)

## 本章使用的服务与地址

- `openplc`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，Node-RED 发起一次对 `%MW0` 的读取。
2. 转成结构更稳定的 JSON 报文。
3. 发布到 `openplc/auto/temperature`。
4. 若仍处于运行状态，5 秒后再次读取。
5. 再由 `mqtt in` 回订阅到 Debug。

## 关键寄存器与 topic

- PLC 地址：`%MW0`
- MQTT topic：`openplc/auto/temperature`
- 关键字段：`mode`、`value`

## 如何操作

1. 打开 `04 OpenPLC Auto Temperature Reader`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 Debug 面板中的持续输出。
5. 如有需要，同时打开 EMQX Dashboard 观察 topic。
6. 需要停止时点击 `Stop`。

## 应该观察什么

- topic 为 `openplc/auto/temperature`。
- `mode` 为 `auto-generated`。
- `value` 会持续变化。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。
- 你看到的不再是单纯寄存器值，而是一个可以被系统消费的报文。

## 常见误解或边界

- 这仍然是单点采集，只是比第 03 章多了一层报文化。
- topic 仍然是教学风格，不是完整生产风格 namespace。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 知道采集值进入 MQTT 时通常需要一个更稳定的消息结构。
- 理解“先采集，再报文化”是后续多点建模的基础。

## 下一章为什么接着读它

第 05 章会第一次进入“多点同时读取”，你会开始面对数组拆解和业务字段映射，而不再是单一温度值。
