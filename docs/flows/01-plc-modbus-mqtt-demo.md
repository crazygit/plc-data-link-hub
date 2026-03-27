# 第 01 章：PLC Modbus MQTT Demo

对应 flow：[`flows/01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json)

## 这章要解决什么问题

先理解最朴素的数据链路，不引入 OpenPLC 地址映射，也不引入 PLC 程序运行逻辑，只关注三件事：

- Node-RED 能否写寄存器
- Node-RED 能否把同一个值读回来
- 读回值能否进入 MQTT 并再次被看见

这是整套教材的起点。后面所有章节，本质上都建立在这条链路之上。

## 前置知识

这是一章零门槛实验，没有前置章节要求。

建议先知道两个词：

- Holding Register：可读可写寄存器
- MQTT Topic：消息发布的路径名

## 本章使用的服务与地址

- `modbus-server`
  Modbus/TCP：`localhost:5020`
- `node-red`
  Web UI：`http://localhost:1880`
- `emqx`
  MQTT：`localhost:1883`

## 数据链路怎么流动

1. 在 Node-RED 里手动输入一个温度值。
2. 把这个值写入 `modbus-server` 的 Holding Register `0`。
3. 延迟后回读同一地址。
4. 把回读值组装成 MQTT payload。
5. 发布到 `plc/demo/temperature`。
6. 再由 `mqtt in` 节点订阅并显示到 Debug。

这章最重要的认识是：即使没有真实 PLC 程序，也能先把“协议链路”学清楚。

## 关键寄存器与 topic

- Holding Register：`0`
- MQTT topic：`plc/demo/temperature`
- 关键字段：`value`、`source`

## 如何操作

1. 打开 Node-RED。
2. 进入 `01 PLC Modbus MQTT Demo`。
3. 修改 `Write Temperature` 的 `payload`，例如 `25`。
4. 点击 `Deploy`。
5. 点击 `Write Temperature` 左侧按钮。

## 应该观察什么

- `Write ack` 没有报错。
- `Read temperature from HR0` 读到你刚写入的值。
- `MQTT received` 中的 `payload.value` 与读回值一致。
- topic 是 `plc/demo/temperature`。

## 常见误解或边界

- 这章不是 PLC 教学，而是 Modbus 和 MQTT 最小链路教学。
- 这里的寄存器 `0` 不对应 OpenPLC `%MW0`，不要混在一起。
- 如果这章不通，后面章节通常也不值得继续，因为基础链路还没打通。

## 学完这一章后应掌握什么

- 知道“写寄存器 -> 回读 -> MQTT”是可以拆开观察的。
- 知道 Node-RED 在这套项目里同时承担客户端、转换器和观察台的角色。

## 下一章为什么接着读它

第 02 章会把同样的链路迁移到 OpenPLC，让你开始建立“PLC 地址”和“Modbus 地址”之间的映射直觉。
