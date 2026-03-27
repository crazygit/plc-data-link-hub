# 第 03 章：OpenPLC Single Point Polling Demo

对应 flow：[`flows/03-openplc-single-point-polling-demo.json`](../../flows/03-openplc-single-point-polling-demo.json)

## 这章要解决什么问题

前两章都在强调“写进去再读出来”。这一章开始转向更贴近现场采集的模型：Node-RED 周期性从 PLC 读取数据，而不是手动触发一次写入。

## 前置知识

建议先完成：

- [`02-openplc-runtime-mqtt-demo.md`](./02-openplc-runtime-mqtt-demo.md)

## 本章使用的服务与地址

- `openplc`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`

## 温度数据来自哪里

这里的温度值不是手动输入的，也不是外部设备上报的，而是 OpenPLC 默认程序自己生成的。

- 当前 `openplc` 默认程序是 [`openplc-programs/auto_temperature.st`](../../openplc-programs/auto_temperature.st)
- 这个程序把 `%MW0` 当作温度变量
- 它从 `20` 开始，每秒加 `1`
- 到 `80` 后重新回到 `20`

所以这一章里 Node-RED 读取到的，其实是 OpenPLC 运行时持续写入 `%MW0` 的结果。

## 数据链路怎么流动

1. 点击 `Start` 后，Node-RED 发起一次对 `%MW0 (1024)` 的读取。
2. `function` 节点只提取单个温度值。
3. 若仍处于运行状态，5 秒后再次读取。
4. 结果直接输出到 Debug。

这章刻意不接 MQTT，因为要先把“采集本身”看清楚。

## 关键寄存器与输出

- PLC 地址：`%MW0`
- Modbus 地址：`1024`
- 观察点：`Temperature value`

## 如何操作

1. 打开 `03 OpenPLC Single Point Polling Demo`。
2. 点击 `Deploy`。
3. 点击 `Start`。
4. 打开 Debug 面板观察连续输出。
5. 需要停止时点击 `Stop`。

## 应该观察什么

- `Temperature value` 每 5 秒刷新一次。
- 值会在 `20` 到 `80` 之间循环变化。
- 点击 `Start` 后开始轮询，点击 `Stop` 后输出应停止。
- 不需要手动点击写入按钮，也能持续看到数据。

## 常见误解或边界

- 这一章的重点不是 MQTT，而是“轮询”。
- 看到连续变化，说明 OpenPLC 程序正在运行，不只是地址可访问。
- `Stop` 可能会在当前这一次读取完成后才停下来，不一定精确打断正在路上的请求。
- 如果数值不变化，先回 OpenPLC `Dashboard` 或 `Monitoring` 确认程序状态。

## 学完这一章后应掌握什么

- 理解采集场景里，Node-RED 更常扮演读取者而不是写入者。
- 能区分“单次交互”与“周期采集”这两种实验模式。

## 下一章为什么接着读它

第 04 章会在这一章的基础上补回 MQTT，把单点轮询结果组织成更稳定的报文。
