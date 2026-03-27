# 第 07 章：OpenPLC Process Line Threshold Monitor

对应 flow：[`flows/07-openplc-process-line-threshold-monitor.json`](../../flows/07-openplc-process-line-threshold-monitor.json)

## 这章要解决什么问题

有了 telemetry 之后，还需要理解另一类重要消息：状态。状态不是简单重复发送原始数值，而是把数值映射成更容易消费的业务状态。

## 前置知识

建议先完成：

- [`06-openplc-process-line-telemetry.md`](./06-openplc-process-line-telemetry.md)

## 本章使用的服务与地址

- `openplc-process`
  Modbus/TCP：`localhost:5022`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，每 5 秒读取 `%MW0-%MW2`。
2. 根据阈值分别计算 `temperature`、`pressure`、`motor_running` 三类状态。
3. 每类状态发布到自己的 `state/{state_type}` topic。
4. 用通配订阅统一观察。

## 关键 topic 与状态语义

- `state/temperature`
  例如 `normal`、`high`
- `state/pressure`
  例如 `low`、`normal`、`high`
- `state/motor_running`
  例如 `running`、`stopped`

这些消息使用 `QoS 1` 且 `retain=true`。

## 如何操作

1. 打开 `07 OpenPLC Process Line Threshold Monitor`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察 `Retained state payloads` 和 `MQTT received`。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- 三类状态 topic 分开发布。
- 新订阅者也能立即收到当前状态。
- 同样的底层寄存器值，被映射成更适合业务判断的离散状态。
- 点击 `Start` 后开始发布，点击 `Stop` 后输出应停止。

## 常见误解或边界

- state 不等于原始 telemetry。
- retained 消息的重点是“表达当前状态”，不是“表达历史序列”。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 能区分原始数值和业务状态。
- 理解 retained topic 在状态同步中的作用。

## 下一章为什么接着读它

第 08 章会进一步进入事件模型。和状态不同，事件强调“发生了变化”而不是“现在是什么”。
