# 第 13 章：OpenPLC Slave Device Holding Register Writer

对应 flow：[`flows/13-openplc-slave-device-holding-register-writer.json`](../../flows/13-openplc-slave-device-holding-register-writer.json)

## 这章要解决什么问题

前两章都在读 `Slave Devices` 映射区。这一章开始验证另一半能力：通过 OpenPLC `%QW100` 这类输出映射地址，把值写回外部从站。

## 前置知识

建议先完成：

- [`12-openplc-slave-device-telemetry.md`](./12-openplc-slave-device-telemetry.md)

## 本章使用的服务与地址

- `openplc`
  Web UI：`http://localhost:8081`
  Modbus/TCP：`localhost:5021`
- `node-red`
  Web UI：`http://localhost:1880`

## 数据链路怎么流动

1. 在 Node-RED 中准备一个待写入的值。
2. 把值写到 OpenPLC 输出映射地址，例如 `%QW100`。
3. OpenPLC 再把这个值写到下游从机的 Holding Register `0`。
4. 通过回读或页面交叉确认写入是否生效。

## 关键寄存器

- 重点地址：`%QW100`
- 它表示 OpenPLC 挂接从站时的写出映射区，不是前面默认程序的内部变量区

## 如何操作

1. 打开 `13 OpenPLC Slave Device Holding Register Writer`。
2. 修改写入值，默认示例值是 `123`。
3. 点击 `Deploy`。
4. 触发写入。
5. 观察回读结果是否等于写入值。
6. 如需更严格验证，可再去读下游 `modbus` 从机的 Holding Register `0`。

## 应该观察什么

- 写入过程没有报错。
- `%QW100` 的回读值等于你刚写入的值。
- 在默认仓库环境下，下游 `modbus` 从机的 `Holding Register 0` 也会变成同一个值。
- 这证明 OpenPLC 不只是“读外部设备”，也可以“通过映射写外部设备”。

## 常见误解或边界

- `%QW100` 的语义依赖你在 `Slave Devices` 里的映射配置。
- 如果配置和目标设备不一致，写入结果可能无法解释。

## 学完这一章后应掌握什么

- 理解 OpenPLC 映射区不仅有输入，也有输出。
- 理解映射配置决定了地址的真实业务含义。

## 下一章为什么接着读它

第 14 章会把 Node-RED 的读写结果和 OpenPLC `Monitoring` 页面逐项对照，进入更严格的交叉验证。
