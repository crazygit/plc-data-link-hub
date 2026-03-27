# 第 08 章：OpenPLC Process Line Alarm

对应 flow：[`flows/08-openplc-process-line-alarm.json`](../../flows/08-openplc-process-line-alarm.json)

## 这章要解决什么问题

如果每秒都把异常状态重复发出去，消费者会很难处理。事件模型的关键是：只有状态发生变化时才发消息。这一章就是用过程线演示这个思想。

## 前置知识

建议先完成：

- [`07-openplc-process-line-threshold-monitor.md`](./07-openplc-process-line-threshold-monitor.md)

## 本章使用的服务与地址

- `openplc-process`
  Modbus/TCP：`localhost:5022`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 点击 `Start` 后，每 5 秒读取过程线寄存器。
2. 计算是否进入或退出告警条件。
3. 只有当状态边界变化时才发布事件。
4. 把事件发送到 `events/{event_type}` topic。

## 关键理解

- telemetry：持续上报当前数值
- state：持续表达当前状态
- event：只在状态变化时发一次

这三者是不同层次，不是同一种消息换个名字。

## 如何操作

1. 打开 `08 OpenPLC Process Line Alarm`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 观察告警事件是否只在切换瞬间出现，而不是每轮轮询都刷一次。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- 事件数量明显少于 telemetry。
- 告警进入和恢复通常各自对应一条事件。
- 你可以从消息稀疏度上直观看出“事件”与“采样”的差异。
- 点击 `Start` 后开始轮询，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 事件不是 retained 当前值。
- 如果你看到每秒都发同一条告警，说明它更像 telemetry，不像 event。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解“状态变化才发事件”的设计理由。
- 知道告警流通常是在状态模型之上再加一层边沿检测。

## 下一章为什么接着读它

第 09 章会进入更高一层的报文建模：不是单设备的状态或事件，而是网关视角的层级聚合。
