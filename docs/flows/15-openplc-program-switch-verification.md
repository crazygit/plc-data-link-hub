# 第 15 章：OpenPLC Program Switch Verification

对应 flow：[`flows/15-openplc-program-switch-verification.json`](../../flows/15-openplc-program-switch-verification.json)

## 这章要解决什么问题

这是整套教材的收束章节。前面你一直在读寄存器、看地址、看消息；这一章要把这些理解提升一级：寄存器地址本身并不天然等于业务语义，真正赋予它语义的是当前运行程序。

## 前置知识

建议先完成：

- [`14-openplc-monitoring-cross-check.md`](./14-openplc-monitoring-cross-check.md)
- [`../services/openplc.md`](../services/openplc.md) 中 `Programs` 章节

## 本章使用的服务与地址

- `openplc`
  Web UI：`http://localhost:8081`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`

## 数据链路怎么流动

1. 在 OpenPLC `Programs` 页面切换程序。
2. 点击 `Start` 后，保持读取 `%MW0-%MW2`。
3. 观察同一批地址在程序切换前后，值变化模式和字段语义都发生变化。

## 关键理解

默认程序下：

- `%MW0` 可能表示 `temperature`
- `%MW1` 可能表示 `pressure`
- `%MW2` 可能表示 `motor_running`

切到 `program_switch_demo.st` 后：

- `%MW0` 变成 `mode_code`
- `%MW1` 变成 `tank_level`
- `%MW2` 变成 `high_level_alarm`

## 如何操作

1. 在 OpenPLC `Programs` 页面上传并启动 `program_switch_demo.st`。
2. 打开 `15 OpenPLC Program Switch Verification`。
3. 点击 `Deploy`。
4. 点击 `Start`。
5. 观察程序切换前后的读数和字段解释差异。
6. 需要停止时点击 `Stop`。

## 应该观察什么

- 地址没变，但数值变化规律变了。
- 地址没变，但业务含义也变了。
- 这说明“地址”只是容器，“程序”才决定语义。
- 点击 `Start` 后开始轮询，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 不要把 `%MW0` 永远理解成温度。
- 任何寄存器解释都必须结合当前程序、映射配置和文档上下文。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解 PLC 数据采集不能脱离程序上下文。
- 理解为什么真实项目里必须同时维护点位文档、程序版本和报文字段定义。

## 读完整套教材后

如果你已经走完 `01-15`，就已经完整经历了：

- 从最小 Modbus 链路入门
- 到单点与多点采集
- 到 telemetry、state、event、gateway 建模
- 再到 OpenPLC 映射、监控和程序语义切换

这时再回看 [`../services/openplc.md`](../services/openplc.md) 或各个 flow JSON，会更容易把页面、地址、程序和消息四层关系连起来。
