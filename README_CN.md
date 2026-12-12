# LunaFlex

[English](README.md) | [Product Contract](docs/PRODUCT_CONTRACT.md)

LunaFlex 是从 LunaFlux 抽离出来的原生 MoonBit Transformer 推理核心。它保留确定性模型定义、分词器、连续批处理调度、KV 元数据、前缀复用、采样、设备资源管理、静态执行以及 BF16 算子基础，剔除了服务适配层、部署发布、发布证据、张量并行、NCCL、FP8 和 I8 路径。

## 职责边界

首个核心版本涵盖以下模块：

- 有界分词器与模型元数据准入
- safetensors 文件校验与稠密 Llama 权重绑定
- 不可变模型、设备、内存与执行计划
- 连续批处理调度器状态机
- 分代分页 KV 元数据与压缩前缀复用
- 确定性采样逻辑
- 私有 ABI 之后的显式 CUDA 资源所有权
- 无状态 BF16 与参考执行契约

HTTP 接口、OpenAI 兼容层、进程托管、集群集成、OCI 镜像、发布证据、量化、多卡执行以及算子验收流程均归属外部项目或可选包，不纳入本仓库。

## 代码来源与架构

初始代码从 LunaFlux 源码按同一 Apache-2.0 许可证机械抽离而来。包导入路径已由 `vectie/lunaflux` 切换至 `vectie/lunaflex`，可选特性边直接裁除，未在内部重写。具体来源提交记录与兼容性取舍见 [docs/PROVENANCE.md](docs/PROVENANCE.md)。

分包层级与单向依赖约束见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。完整的能力边界、集成契约与限制说明见 [docs/PRODUCT_CONTRACT.md](docs/PRODUCT_CONTRACT.md)。

## 集成方式

LunaFlex 作为标准 MoonBit 模块在编译期直接链接到宿主程序，无需运行时动态库加载。根包暴露稳定的核心版本号（`core_version`）、ABI 版本号（`core_abi_version`）和能力集合（`core_capabilities`），宿主可在构建或启动阶段校验核心契约是否满足要求。

## 验证命令

运行确定性微型 Llama 验收路径：

~~~sh
moon run --target native cmd/lunaflex_smoke
~~~

该命令会构建 BF16 Llama 执行计划，加载 safetensors 测试固件，运行 CPU 参考计算图，通过贪心采样生成 3 个 token。这条路径仅用作功能冒烟检查，性能压测与物理 CUDA 验收由外部流程负责。

完整的本地验证边界如下：

~~~sh
moon info
moon fmt
moon check --target native --deny-warn
moon test --target native --deny-warn
~~~
