# 第 14 章：OpenPLC Monitoring Cross Check

对应 flow：[`flows/14-openplc-monitoring-cross-check.json`](../../flows/14-openplc-monitoring-cross-check.json)

## 这章要解决什么问题

当链路已经变复杂时，只看 Node-RED 往往不够。这一章强调“交叉验证”：把 Node-RED 读到的 `%IW100-%IW102`、`%QW100` 和 OpenPLC `Monitoring` 页面逐项对照。

## 前置知识

建议先完成：

- [`13-openplc-slave-device-holding-register-writer.md`](./13-openplc-slave-device-holding-register-writer.md)
- [`../services/openplc.md`](../services/openplc.md) 中 `Monitoring` 章节

## 本章使用的服务与地址

- `openplc`
  Web UI：`http://localhost:8081`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`

## 数据链路怎么流动

1. 点击 `Start` 后，Node-RED 开始周期读取映射区点位。
2. OpenPLC `Monitoring` 页面展示同一批点位。
3. 两边对照，确认地址、值和语义一致。

## 关键点位

- `%IW100-%IW102`
- `%QW100`

## 如何操作

1. 打开 `14 OpenPLC Monitoring Cross Check`。
2. 同时打开 OpenPLC `Monitoring` 页面。
3. 点击 `Deploy`。
4. 点击 `Start`。
5. 对照 Node-RED 输出和页面显示。
6. 需要停止时点击 `Stop`。

## 应该观察什么

- 默认情况下，`%IW100-%IW102` 应该对应 `11/22/33`，并且在 Node-RED 与 `Monitoring` 两边一致。
- 如果你先完成了第 13 章，那么 `%QW100` 应该等于你刚写入的值。
- 如果有写入动作，页面中的值变化也能同步反映。
- 你不再只依赖单一观察渠道判断“系统正常”。
- 点击 `Start` 后开始轮询，点击 `Stop` 后输出应停止。

## 常见误解或边界

- 脚本抓取不到页面细节，不代表页面功能失效，浏览器观察仍然更可靠。
- 如果两边不一致，先检查地址段、映射配置和刷新节奏。
- `Stop` 可能会在当前这一轮读完输入区和输出区后才停下来，不一定精确打断正在路上的请求。

## 学完这一章后应掌握什么

- 理解现场验证要尽量做多视角交叉确认。
- 能把 Node-RED、OpenPLC 页面和地址映射对应起来。

## 下一章为什么接着读它

第 15 章会进一步证明一件更重要的事：同样的地址，切换程序后可以拥有完全不同的业务语义。
