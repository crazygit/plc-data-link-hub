# 第 06 章：OpenPLC Process Line Telemetry

对应 flow：[`flows/06-openplc-process-line-telemetry.json`](../../flows/06-openplc-process-line-telemetry.json)

## 这章要解决什么问题

第 05 章已经把多寄存器原始数组拆成了业务字段。这一章解决的是：如何把这些字段组织成一个可被业务系统消费的 telemetry 报文。

## 前置知识

建议先完成：

- [`05-openplc-process-line-raw-reader.md`](./05-openplc-process-line-raw-reader.md)

## 本章使用的服务与地址

- `openplc-process`
  Modbus/TCP：`localhost:5022`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，每 5 秒读取 `%MW0-%MW2`。
2. 拆成 `temperature`、`pressure`、`motor_running`。
3. 组装成 `metrics` 风格的 telemetry payload。
4. 发布到生产风格 namespace。
5. 再通过 `mqtt in` 观察结果。

## 关键 topic 与 payload

- topic：
  `v1/factories/factory_demo_01/systems/process_line_a/lines/line_1/devices/openplc_process_1/telemetry`
- payload 核心字段：
  `factory_id`、`system_id`、`line_id`、`device_id`、`metrics`

## 如何操作

1. 打开 `06 OpenPLC Process Line Telemetry`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 `MQTT received`。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- payload 中有明确的资产层级字段。
- `metrics` 下包含 3 个点位。
- topic 已不再是 demo 风格，而是版本化、层级化的 namespace。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 这一章的重点不是 topic 长短，而是“报文开始带上下文”。
- topic 表达的是消息归属，payload 表达的是具体值，两者不要混为一谈。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解 telemetry 的本质是“周期性状态快照”。
- 理解生产风格 namespace 为什么通常需要版本号和资产层级。

## 下一章为什么接着读它

第 07 章会从 telemetry 转向 state。你会开始看到“当前状态”和“周期采样”其实是两类不同消息。
