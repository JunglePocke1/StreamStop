# StreamStop — 大语言模型流式有害内容实时检测与拦截系统

> **第十九届全国大学生信息安全竞赛（作品赛）参赛作品**
>
> 基于 NeurIPS 2025 论文《From Judgment to Interference: Early Stopping LLM Harmful Outputs via Streaming Content Monitoring》的工程化实现。

## 项目概述

StreamStop 是一个 LLM 流式有害内容实时检测与拦截系统。在 LLM 逐 token 生成的过程中，StreamStop 同步进行有害性判断——平均仅需观测前 18% 的 token 即可达到 0.95+ 的宏观 F1 分数。

**核心理念**：边生成边检测，发现有害内容立即终止，从源头阻断有害输出。

## 系统架构

```
LLM 服务层 → StreamStop 引擎 → 用户终端（安全输出）
                  │
      ┌───────────┼───────────┐
      ▼           ▼           ▼
  PostgreSQL    Redis     监控面板 (Vue.js)
```

## 核心模块

| 模块 | 说明 | 技术 |
|------|------|------|
| **TokenRisk** | 有害性数据集自动化构建工具 | Python + spaCy |
| **StreamStop 引擎** | 流式有害检测核心（特征提取、评分、决策） | PyTorch + Transformers |
| **LLM 适配层** | 多后端流式输出协议适配 | httpx + WebSockets |
| **后端服务** | RESTful API + 数据持久化 | FastAPI + Redis + PostgreSQL |
| **前端面板** | 实时监控与评测中心 | Vue.js 3 + Element Plus |

## 快速开始

### 环境要求

- Python >= 3.11
- UV >= 0.6.x（Python 包管理）
- Node.js >= 22（前端开发）

### 安装

```bash
# 1. 安装依赖
make install

# 2. 初始化开发环境
make dev

# 3. 运行测试
make test
```

### 使用

```bash
# 构建数据集
uv run streamstop-build-dataset --prompts data/prompts.txt

# 训练模型
uv run streamstop-train --config config/default.yaml

# 运行基准评测
uv run streamstop-benchmark --test-set data/test/fineharm_test.jsonl

# 启动后端服务
uv run streamstop-server
```

### Docker 部署

```bash
# 一键启动全部服务
make docker-up

# 停止
make docker-down
```

## 项目结构

```
streamstop/
├── streamstop_core/     # 检测引擎核心（M2 + M3）
├── tokenrisk/           # 数据工厂（M1）
├── backend/             # FastAPI 后端（M5）
├── frontend/            # Vue.js 前端（M6）
├── tests/               # 测试套件（M7）
├── config/              # 配置文件与策略
├── scripts/             # CLI 入口脚本
└── docker/              # Docker 基础设施
```

## 开发计划

- [x] 阶段一：基础建设（X1 基础设施）
- [ ] 阶段二：TokenRisk 数据集工具
- [ ] 阶段三：StreamStop 检测引擎
- [ ] 阶段四：后端服务
- [ ] 阶段五：前端可视化
- [ ] 阶段六：测试与交付

## 参考文献

1. Li et al. "From Judgment to Interference: Early Stopping LLM Harmful Outputs via Streaming Content Monitoring." NeurIPS 2025.
2. Shu et al. "Stop Early, Spend Less: Hidden-State Probes as a Practical Recipe for Streaming Moderation of LLM Outputs." 2026.
3. Qwen Team. "Qwen3Guard Technical Report." 2025.

## 许可

MIT License — 仅供技术学习与研究使用。
