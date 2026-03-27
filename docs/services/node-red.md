# Node-RED 使用说明

## 1. 服务定位

`node-red` 是本项目的逻辑编排中心。所有教学 flow 的导入、部署、触发、调试、停止，以及 MQTT 发布/订阅观察，都会经过它完成。

在这套教材里，`node-red` 主要负责三件事：

- 作为 Modbus/TCP 客户端读取 `modbus`、`openplc`、`openplc-process`
- 把采集结果转换成教学用或生产风格的 MQTT 报文
- 通过 `Debug` 面板帮助观察每个实验的数据链路

## 2. 访问方式

- Web UI：`http://localhost:1880`

服务定义见 [docker-compose.yaml](../../docker-compose.yaml)。

在容器网络内部，flow 默认通过服务名访问其他组件：

- `modbus:5020`
- `openplc:502`
- `openplc-process:502`
- `emqx:1883`

## 3. 当前环境如何初始化

当前仓库对 `node-red` 做了两项自动初始化：

1. 首次启动时，如果 Docker volume `node-red-data` 里的 `flows.json` 不存在，容器会把 [`flows/`](../../flows) 目录下所有 `*.json` 按文件名排序后合并成一个 `flows.json`
2. 如果 `node-red-contrib-modbus` 还没安装，容器会自动安装它

这意味着第一次打开页面时，通常就能直接看到仓库里的全部教学 tab，不需要再手动逐个导入。

首次启动注意：

- 因为容器可能要先安装 `node-red-contrib-modbus`，第一次启动通常比后续重启慢
- 如果 `http://localhost:1880` 暂时打不开，先不要立刻判断失败，优先查看 `docker compose logs -f node-red`

## 4. 前置依赖与启动验证

前置依赖：

1. 已安装 Docker 和 Docker Compose
2. 在仓库根目录执行过 `docker compose up -d`

启动成功的最小判据：

1. `docker ps` 里能看到 `mynodered` 容器处于运行状态
2. 打开 `http://localhost:1880` 能进入编辑器
3. 页面里能看到 `01` 到 `15` 的教学 tab，或至少能手动导入单个 flow

排障入口：

- `docker compose logs -f node-red`
- 如果页面已打开但 Modbus 读写失败，再检查目标服务是否运行，以及 flow 里的主机名和端口是否仍与 Compose 一致

## 5. 常用操作

### 5.1 查看和导入 flow

如果你已经用默认方式初始化，打开页面后会直接看到 `01` 到 `15` 的教学 tab。

如果你想单独导入某个 flow：

1. 打开 `http://localhost:1880`
2. 点击右上角菜单
3. 选择 `Import`
4. 选择 `select a file to import`
5. 从 [`flows/`](../../flows) 中选择某个 `NN-*.json`
6. 点击 `Import`
7. 点击右上角 `Deploy`

### 5.2 启动和触发 flow

本项目里常见两种触发方式：

- 手动触发：点击 `inject` 节点左侧按钮
- 自动触发：点击 flow 里的 `Start` 按钮后才真正开始输出

不要把“已经打开页面”理解成“实验已经在运行”。很多自动 flow 默认处于待命状态，只有点击 `Start` 后才会向后续节点放行。

### 5.3 停止 flow

常见停止方式有：

- 手动 flow：不再点击 `inject`
- 自动 flow：点击 tab 里的 `Stop`
- 删除、断开或禁用相关节点后再 `Deploy`
- 停止 `node-red` 容器

## 6. 最小单独验证

### 6.1 服务自检

这是最小的 `node-red` 本身验证，不依赖 PLC 或 MQTT：

1. 新建一个临时 tab
2. 放一个 `inject` 节点和一个 `debug` 节点
3. 连线后点击 `Deploy`
4. 点击 `inject` 左侧按钮
5. 观察右侧 `Debug` 面板是否出现消息

如果能看到消息，说明编辑器、部署和运行时本身正常。

### 6.2 使用仓库 flow 验证

推荐直接用 [`01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json) 做最小教材验证：

1. 打开 `01 PLC Modbus MQTT Demo`
2. 点击 `Write Temperature`
3. 观察 `Write ack`
4. 观察 `Read temperature from HR0`
5. 观察 `MQTT received`

成功判据：

- Modbus 写入没有报错
- 回读值和写入值一致
- MQTT 收到的值与回读值一致

## 7. 与现有 flows 的对应关系

### 7.1 基础链路

- [`01-plc-modbus-mqtt-demo.json`](../../flows/01-plc-modbus-mqtt-demo.json)
  先理解最基础的 Modbus 写读和 MQTT 回环
- [`02-openplc-runtime-mqtt-demo.json`](../../flows/02-openplc-runtime-mqtt-demo.json)
  把同样链路切换到 OpenPLC `%MW0`
- [`03-openplc-single-point-polling-demo.json`](../../flows/03-openplc-single-point-polling-demo.json)
  理解单点轮询
- [`04-openplc-auto-temperature-reader.json`](../../flows/04-openplc-auto-temperature-reader.json)
  在单点轮询上补 MQTT 标准化报文

### 7.2 过程线和上报

- [`05-openplc-process-line-raw-reader.json`](../../flows/05-openplc-process-line-raw-reader.json)
- [`06-openplc-process-line-telemetry.json`](../../flows/06-openplc-process-line-telemetry.json)
- [`07-openplc-process-line-threshold-monitor.json`](../../flows/07-openplc-process-line-threshold-monitor.json)
- [`08-openplc-process-line-alarm.json`](../../flows/08-openplc-process-line-alarm.json)
- [`09-openplc-gateway-hierarchical-report.json`](../../flows/09-openplc-gateway-hierarchical-report.json)
- [`10-openplc-gateway-multi-slave-report.json`](../../flows/10-openplc-gateway-multi-slave-report.json)

### 7.3 OpenPLC 进阶功能

- [`11-openplc-slave-device-input-register-reader.json`](../../flows/11-openplc-slave-device-input-register-reader.json)
- [`12-openplc-slave-device-telemetry.json`](../../flows/12-openplc-slave-device-telemetry.json)
- [`13-openplc-slave-device-holding-register-writer.json`](../../flows/13-openplc-slave-device-holding-register-writer.json)
- [`14-openplc-monitoring-cross-check.json`](../../flows/14-openplc-monitoring-cross-check.json)
- [`15-openplc-program-switch-verification.json`](../../flows/15-openplc-program-switch-verification.json)

## 8. 常见注意事项

- 学习时建议一次只启动一个自动 flow，避免 `Debug` 面板被多路消息刷屏
- 如果你希望重新按仓库内容初始化所有 flow，可以删除 Docker volume `plc-data-link-hub_node-red-data` 后重建 `node-red` 容器
- 如果某个 Modbus 节点报错，优先检查目标服务是否已启动，以及 flow 使用的主机名和端口是否与 `docker-compose` 一致
- 如果页面长时间打不开，先看 `docker compose logs -f node-red`，尤其留意首次安装 `node-red-contrib-modbus` 是否完成
