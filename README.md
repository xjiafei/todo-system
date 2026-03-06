# Todo System — 个人待办管理系统

AIFD（AI Full-process Development）框架验证项目。

## 技术栈
- **后端**：Spring Boot 3.x + Java 17 + MySQL 8.x
- **前端**：React 18 + TypeScript
- **测试**：JUnit 5（后端） + Jest/Vitest（前端）

## 项目结构
```
todo-system/
├── backend/          # Spring Boot 后端
├── frontend/         # React 前端
├── docs/
│   ├── specs/        # 需求、设计文档（AI 生成）
│   └── knowledges/   # 编码规范、设计模板、领域知识
├── workspace/        # AIFD 流水线状态
└── .claude/          # Claude Code agent 配置
```

## AIFD 流程
1. **需求分析** → docs/specs/requirements.md
2. **产品设计** → docs/specs/product.md
3. **技术设计** → docs/specs/tech.md
4. **编码实现** → backend/ + frontend/
5. **测试验证** → 测试代码 + 测试报告

## 状态
查看 `workspace/pipeline.json` 了解当前流水线状态。
