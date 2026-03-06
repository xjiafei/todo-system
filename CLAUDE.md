# CLAUDE.md — AIFD 任务指令

## 项目概述
- 项目：Todo System
- 类型：前后端分离 Web 应用
- 技术栈：Spring Boot 3.x + React 18 + MySQL 8

## 当前阶段：tech（技术设计）

### 任务目标
根据产品设计文档，生成完整的技术设计文档。

### 输入文档
- `docs/specs/requirements.md` — 需求规格文档
- `docs/specs/product.md` — 产品设计文档

### 输出要求
生成 `docs/specs/tech.md`，包含：
1. 系统架构设计 — 前后端分离架构图，组件交互
2. API 详细设计 — DTO 定义、错误码、跨域配置
3. 数据库设计 — DDL 语句、索引、字段约束
4. 技术选型说明 — 版本、选型理由
5. 项目工程结构 — 后端 package、前端目录
6. 环境配置 — 数据库、端口、开发环境

### 约束
- Spring Boot 3.x + Spring Data JPA + MySQL 8
- React 18 + TypeScript + Vite
- 不引入 Redux
- 单用户，无认证
- REST API 以 /api 开头
- 后端 8080，前端 3000
