# Superspec — 知识飞轮工作流

Superspec 是 OpenSpec 的 Schema 扩展项目，将 **OpenSpec**（结构化工作流）、**Superpowers**（Agent 行为编排）和 **OpenWiki**（知识沉淀与检索）三者连接为"知识飞轮"。

```
┌─────────────────────────────────────────────────────────┐
│                   知识飞轮                               │
│                                                         │
│   开发 (OpenSpec) ──distill──▶ Wiki (OpenWiki)          │
│        ▲                          │                     │
│        │         query            │                     │
│        └──────────────────────────┘                     │
│                                                         │
│   Superpowers 在 apply 阶段驱动执行                      │
└─────────────────────────────────────────────────────────┘
```

## 核心理念

| 组件 | 职责 |
|------|------|
| **OpenSpec** | 产出 Spec（需求定义），管理流程完整性 |
| **Superpowers** | follow Spec 驱动执行（子代理编排、TDD、调试） |
| **OpenWiki** | 沉淀设计经验，反哺后续变更 |

## 工作流

Superspec 保持 `spec-driven` 的 DAG 不变：

```
explore → proposal → specs → design → tasks → apply → archive
```

### 各阶段说明

| 阶段 | 产出 | 说明 |
|------|------|------|
| **explore** | 无 | 探索问题空间，可选查询 OpenWiki 获取历史经验 |
| **proposal** | `proposal.md` | 记录 Why & What |
| **specs** | `specs/*/spec.md` | 需求定义，使用 SHALL/MUST + Scenario |
| **design** | `design.md` | 技术设计，标注 **待蒸馏** 的设计决策 |
| **tasks** | `tasks.md` | 融合制品：checkbox 进度追踪 + @superpowers 执行元数据 |
| **apply** | 代码 | Superpowers follow Spec 执行，OpenSpec 管理进度 |
| **archive** | 归档 | 可选蒸馏设计决策到 OpenWiki |

## 快速开始

### 1. 配置 Schema

在 `openspec/config.yaml` 中将 schema 设置为 `superspec`：

```yaml
schema: superspec
```

### 2. 配置阶段 Skill 映射

```yaml
phase_skills:
  explore:
    - brainstorming
    - openspec-explore
  proposal:
    - brainstorming
    - writing-plans
  tasks:
    - writing-plans
  apply:
    - subagent-driven-development
    - test-driven-development
    - systematic-debugging
    - verification-before-completion
  archive:
    - finishing-a-development-branch
```

Agent 进入对应阶段时自动加载这些 Skill。

### 3. 配置知识蒸馏

```yaml
wiki_distill:
  enabled: true   # true: archive 时询问蒸馏 / false: 静默跳过
```

### 4. 创建变更

```bash
openspec new change "my-feature"
```

按 DAG 顺序完成各阶段制品，apply 阶段 Superpowers 会自动 follow Spec 执行。

## tasks.md 融合制品

tasks.md 是 Superspec 的核心创新——在 checkbox 格式基础上嵌入 `@superpowers` 元数据，同时满足 OpenSpec 进度追踪和 Superpowers 执行编排。

```markdown
## Phase 1: 数据模型

<!--
  @superpowers:
    skills:
      - test-driven-development
      - subagent-driven-development
    depends_on: none
    review_gate: 模型设计评审
    risk: 中 - ORM 迁移兼容性
    fallback: 阻塞时降级为 mock 实现
-->

- [ ] 1.1 定义 User 模型与迁移
- [ ] 1.2 定义 Session 模型与迁移
- [ ] 1.3 编写模型单元测试

## Phase 2: API 层

<!--
  @superpowers:
    skills:
      - test-driven-development
    depends_on: Phase 1
    review_gate: 安全审查
    risk: 高 - 第三方认证不可用
    fallback: 先实现本地认证
-->

- [ ] 2.1 实现 POST /login
- [ ] 2.2 实现 POST /logout
```

### @superpowers 字段

| 字段 | 类型 | 说明 |
|------|------|------|
| `skills` | list | 本 Phase 激活的 Superpowers Skill。`test-driven-development` 为默认必选项 |
| `depends_on` | string | 前置 Phase 依赖（`Phase N` 或 `none`） |
| `review_gate` | string | 审查检查点，到达时暂停执行两阶段审查（spec 合规 → 代码质量） |
| `risk` | string | 风险等级（高/中/低）和描述 |
| `fallback` | string | BLOCKED 时的降级策略 |

## design.md 待蒸馏标注

在 design.md 中标注重要的设计决策，archive 阶段将自动提取到 OpenWiki：

```markdown
## Decisions

- **决策**: 使用 Redis 缓存会话
- **理由**: 内存数据库，读写性能优于 MySQL
- **备选方案**: MySQL 会话表（性能不足）、Memcached（功能受限）
- **待蒸馏**: true
```

## 知识飞轮闭环

```
explore 阶段                       archive 阶段
────────────                       ────────────
询问用户是否查询 wiki              读取 wiki_distill.enabled
    │                                  │
    ├── 是 → wiki-query               ├── true → 提取 **待蒸馏** 决策
    │        检索历史经验              │          询问用户是否蒸馏
    │        注入 explore 上下文       │              │
    │                                 │              ├── 是 → wiki-distill
    └── 否 → 跳过                     │              │        沉淀到 OpenWiki
                                      │              └── 否 → 跳过
                                      └── false → 静默跳过
```

## 项目结构

```
super-spec/
├── openspec/
│   ├── config.yaml              # Superspec 配置（phase_skills、wiki_distill）
│   └── schemas/
│       └── superspec/
│           ├── schema.yaml      # Superspec Schema 定义
│           └── templates/       # 制品模板
│               ├── proposal.md
│               ├── spec.md
│               ├── design.md    # 含 Distillation Candidates 区域
│               └── tasks.md     # 融合结构模板
├── templates/                   # 全局模板（与 superspec 同步）
├── schema.yaml                  # spec-driven schema（兼容保留）
└── .trae/skills/                # OpenSpec Skills
    ├── openspec-explore/        # 增强：wiki 查询交互
    └── openspec-archive-change/ # 增强：distill 询问逻辑
```

## 从 spec-driven 迁移

1. 将 `openspec/config.yaml` 中的 `schema: spec-driven` 改为 `schema: superspec`
2. 添加 `phase_skills` 和 `wiki_distill` 配置节
3. 更新 `templates/tasks.md` 为融合结构
4. 现有 change 不受影响，新 change 将使用 superspec 工作流
