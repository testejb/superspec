## ADDED Requirements

### Requirement: tasks.md 融合结构
tasks.md SHALL 在保持 checkbox 格式的基础上，通过 HTML 注释嵌入 `@superpowers` 元数据。

#### Scenario: Phase 头部包含 @superpowers 注释
- **WHEN** agent 生成 tasks.md
- **THEN** 每个 `## Phase N:` 标题下方包含 `<!-- @superpowers: ... -->` 注释块

### Requirement: @superpowers 元数据字段
`@superpowers` 注释块 SHALL 支持以下字段：`strategy`、`parallelism`、`depends_on`、`review_gate`、`risk`、`fallback`。

#### Scenario: strategy 字段
- **WHEN** Phase 策略为 TDD
- **THEN** `strategy: tdd`，apply 阶段激活 test-driven-development skill

#### Scenario: parallelism 字段
- **WHEN** Phase 内任务可完全并行
- **THEN** `parallelism: full`，apply 阶段使用 subagent-driven-development 并行派发

#### Scenario: depends_on 字段
- **WHEN** Phase B 依赖 Phase A
- **THEN** `depends_on: Phase A`，apply 阶段在 Phase A 完成后才启动 Phase B

#### Scenario: review_gate 字段
- **WHEN** Phase 结束时需要人工审查
- **THEN** `review_gate` 包含审查描述，apply 阶段到达时暂停

#### Scenario: risk 和 fallback 字段
- **WHEN** Phase 存在阻塞风险
- **THEN** `risk` 标注等级和描述，`fallback` 提供降级方案

### Requirement: checkbox 格式保持兼容
tasks.md 的 checkbox 格式 SHALL 保持与 OpenSpec `apply.tracks` 的兼容性。

#### Scenario: apply.tracks 解析 checkbox
- **WHEN** apply 阶段读取 tasks.md
- **THEN** `- [ ]` 和 `- [x]` 格式的 checkbox 被正确解析为进度状态
