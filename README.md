# PLC Data Link Lab

本项目是一个面向教学的本地 PLC 数据链路实验场，用来帮助读者循序渐进理解这条最小链路：

`变量/传感器 -> PLC 地址空间 -> Modbus/TCP -> Node-RED -> MQTT`

它不追求完整还原生产环境，而是聚焦三件事：

1. 容易启动
2. 容易观察
3. 容易按难度递进理解

## 项目内容

这套实验环境围绕 4 类核心对象展开：

- `modbus-server`
  最小 Modbus/TCP 对端，用来理解“写寄存器 -> 回读 -> MQTT”这条最短链路。
- `openplc`
  单点温度演示 PLC，适合学习 `%MW0` 与 Modbus 地址映射。
- `openplc-process`
  过程线演示 PLC，适合学习多点采集、状态、事件和网关报文。
- `node-red`
  全部教学 flow 的编排和观察中心。

通过这个仓库，你可以逐步掌握：

- Modbus Holding Register 的读写方式
- OpenPLC 地址和 Modbus 地址的对应关系
- Node-RED 如何完成采集、转换、发布、订阅
- MQTT topic 如何从 demo 逐步演进到更接近生产风格的结构
- 从单点数据到多点遥测、告警、网关聚合的学习路径

## 快速开始

启动全部服务：

```sh
docker compose up -d
```

查看运行状态：

```sh
docker ps
```

主要访问入口：

- Node-RED: `http://localhost:1880`
- EMQX Dashboard: `http://localhost:18083`
- OpenPLC: `http://localhost:8081`
- OpenPLC Process: `http://localhost:8082`

默认 EMQX 登录信息：

- 用户名：`admin`
- 密码：`public`

默认 OpenPLC 登录信息：

- 用户名：`openplc`
- 密码：`openplc`

最小验证建议：

1. 打开 Node-RED。
2. 先阅读 [`docs/flows/01-plc-modbus-mqtt-demo.md`](docs/flows/01-plc-modbus-mqtt-demo.md)。
3. 在 `01 PLC Modbus MQTT Demo` 中完成一次写入、回读和 MQTT 观察。

如果你希望 Node-RED 重新按仓库内的全部 flow 初始化：

```sh
docker volume rm plc-data-link-hub_node-red-data
docker compose up -d --force-recreate node-red
```

## 如何阅读这套文档

推荐把这套仓库当成一本从易到难的实验教材来读：

1. 先看 [`docs/README.md`](docs/README.md)，理解整体目录和阅读顺序。
2. 先快速认识 4 份服务手册`docs/services/`，知道每个服务分别负责什么。
3. 再按 `01` 到 `15` 的顺序阅读 `docs/flows/` 下的章节。
4. 遇到服务级细节时，再回到 `docs/services/` 查参考手册。

这套顺序大致分成三段：

- `01-04`
  先建立最小链路、地址映射和单点轮询的直觉。
- `05-10`
  从单点采集进入多点采集、telemetry、state、event、gateway 聚合。
- `11-15`
  进入 OpenPLC `Slave Devices`、`Monitoring` 和程序切换等进阶验证能力。

## 文档索引

总目录：

- [`docs/README.md`](docs/README.md)
  教材总索引和推荐阅读路径。

建议阅读起点：

- [`docs/services/modbus-server.md`](docs/services/modbus-server.md)
  先认识最小 Modbus 对端。
- [`docs/services/node-red.md`](docs/services/node-red.md)
  再认识所有实验共用的编排和观察入口。
- [`docs/services/openplc.md`](docs/services/openplc.md)
  最后熟悉 OpenPLC 页面、程序和地址映射。
- [`docs/services/emqx.md`](docs/services/emqx.md)
  需要观察 MQTT broker 和 Dashboard 时再查这份手册。

分阶段 flow 教材：

- [`docs/README.md`](docs/README.md)
  通过总索引进入 `01-04`、`05-10`、`11-15` 三个阶段。
- [`docs/flows/01-plc-modbus-mqtt-demo.md`](docs/flows/01-plc-modbus-mqtt-demo.md)
  作为整套实验的正式起点。

## 项目结构

核心目录如下：

- [`docker-compose.yaml`](docker-compose.yaml)
  本地实验环境的服务编排入口。
- [`flows/`](flows)
  所有 Node-RED 教学 flow，按 `01` 到 `15` 由浅入深排序。
- [`docs/`](docs)
  项目文档目录，包含教程索引、flow 教材和服务参考手册。
- [`openplc-programs/`](openplc-programs)
  OpenPLC 加载的 Structured Text 程序。
- [`scripts/openplc-entrypoint.sh`](scripts/openplc-entrypoint.sh)
  OpenPLC 容器的启动包装脚本。
- [`volumes/`](volumes)
  Node-RED、EMQX 等容器的持久化目录。
