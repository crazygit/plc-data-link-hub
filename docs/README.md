# PLC Data Link Lab 文档总览

这组文档按“像读一本从易到难的书”来组织。推荐先建立最短链路的直觉，再逐步进入多点采集、消息建模和 OpenPLC 进阶能力。

## 推荐阅读方式

1. 先看根目录 [`README.md`](../README.md)，理解项目目标、启动方式和整体结构。
2. 先浏览下面的“读前准备”，知道每个服务各自负责什么 `docs/services/`。
3. 再按下面的顺序阅读 `docs/flows/`。
4. 遇到服务细节或界面操作问题时，再回到 `docs/services/`。

## 读前准备：先认识服务，再进入链路

这一步不是正式实验章节，而是为了建立角色分工。先知道每个服务在链路里扮演什么角色，再去看 flow，会更容易理解数据为什么这样流动。

1. [`services/modbus-server.md`](./services/modbus-server.md)
   认识最简单的 Modbus/TCP 对端，理解“先打通协议链路”的意义。
2. [`services/node-red.md`](./services/node-red.md)
   认识教学实验的主操作台，知道 flow 如何导入、触发、停止和观察。
3. [`services/openplc.md`](./services/openplc.md)
   认识 PLC 页面、程序、监控、地址映射和 `Slave Devices`。
4. [`services/emqx.md`](./services/emqx.md)
   需要观察 MQTT broker 和 Dashboard 时，再回来看这份手册。

如果你不想一开始看太细，也至少建议先扫一遍前 3 份核心服务文档的“服务定位”部分；需要观察 MQTT broker 时再补看 `emqx`。

## 第一部分：入门链路 `01-04`

这一部分只解决最核心的问题：数据是怎样从寄存器进入 MQTT 的。先不要急着理解复杂建模，先把最短链路看清楚。

1. [`01-plc-modbus-mqtt-demo.md`](./flows/01-plc-modbus-mqtt-demo.md)
   先理解最朴素的“写寄存器 -> 回读 -> MQTT”。
2. [`02-openplc-runtime-mqtt-demo.md`](./flows/02-openplc-runtime-mqtt-demo.md)
   把链路切换到 OpenPLC，理解 `%MW0` 与 `1024` 的映射。
3. [`03-openplc-single-point-polling-demo.md`](./flows/03-openplc-single-point-polling-demo.md)
   从“手动写入”转向“周期采集”。
4. [`04-openplc-auto-temperature-reader.md`](./flows/04-openplc-auto-temperature-reader.md)
   给单点采集补上标准化 MQTT 报文。

## 第二部分：过程线与 MQTT 建模 `05-10`

这一部分从单点进入多点。读者会开始接触一次读取多个寄存器、把数组拆成业务字段、再逐步组织成 telemetry、state、event 和 gateway 报文。

5. [`05-openplc-process-line-raw-reader.md`](./flows/05-openplc-process-line-raw-reader.md)
   先看多点原始读数怎么拆解。
6. [`06-openplc-process-line-telemetry.md`](./flows/06-openplc-process-line-telemetry.md)
   再把多点读数组装成 telemetry。
7. [`07-openplc-process-line-threshold-monitor.md`](./flows/07-openplc-process-line-threshold-monitor.md)
   理解状态型消息和 retained topic。
8. [`08-openplc-process-line-alarm.md`](./flows/08-openplc-process-line-alarm.md)
   理解状态变化才发事件的告警模型。
9. [`09-openplc-gateway-hierarchical-report.md`](./flows/09-openplc-gateway-hierarchical-report.md)
   进入 `gateway -> slaves -> sensors` 的层级报文。
10. [`10-openplc-gateway-multi-slave-report.md`](./flows/10-openplc-gateway-multi-slave-report.md)
    理解多逻辑从机聚合上报。

## 第三部分：OpenPLC 进阶验证 `11-15`

这一部分不再只是读 `%MW0-%MW2`。重点转向 OpenPLC 后台能力，包括 `Slave Devices`、`Monitoring`、写寄存器交叉验证，以及程序切换后的语义变化。

11. [`11-openplc-slave-device-input-register-reader.md`](./flows/11-openplc-slave-device-input-register-reader.md)
    读取 OpenPLC `Slave Devices` 的输入寄存器映射。
12. [`12-openplc-slave-device-telemetry.md`](./flows/12-openplc-slave-device-telemetry.md)
    把映射数据整理成 telemetry。
13. [`13-openplc-slave-device-holding-register-writer.md`](./flows/13-openplc-slave-device-holding-register-writer.md)
    演示通过 `%QW100` 写入真实映射寄存器。
14. [`14-openplc-monitoring-cross-check.md`](./flows/14-openplc-monitoring-cross-check.md)
    把 Node-RED 读到的值和 OpenPLC `Monitoring` 页面逐项对照。
15. [`15-openplc-program-switch-verification.md`](./flows/15-openplc-program-switch-verification.md)
    演示切换程序后，同样地址如何拥有不同业务语义。

## 这套教材的递进逻辑

如果只想快速确认顺序是否合理，可以把整套内容理解成下面 5 个台阶：

1. 先认识服务分工。
2. 再打通最小链路，从写寄存器、回读到 MQTT。
3. 再进入单点轮询和单点报文。
4. 再扩展到多点采集、telemetry、state、event 和 gateway 聚合。
5. 最后进入 OpenPLC 真实映射、监控交叉验证和程序切换后的语义变化。

这也是本仓库从“个体服务认知”走向“整体链路理解”的主线。
