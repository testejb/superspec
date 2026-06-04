## Why

OpenSpec、Superpowers、OpenWiki 是三个独立但互补的系统：OpenSpec 管理结构化工作流，Superpowers 塑造 Agent 行为与编排执行，OpenWiki 沉淀和检索知识。当前三者各自独立运作，缺乏集成——开发过程中无法检索历史经验，完成后无法自动沉淀设计决策，Agent 执行时无法感知 OpenSpec 的阶段上下文。Superspec 通过扩展 OpenSpec Schema 将三者连接为"知识飞轮"，让每次变更都能检索历史经验、按最佳实践执行、并沉淀新知识。

## What Changes

- **新增 `superspec` Schema**：基于 `spec-driven` 扩展，保持原有 DAG（proposal → specs → design → tasks → apply → archive）不变
- **升级 `tasks.md` 为融合制品**：在 checkbox 格式基础上嵌入 `@superpowers` 元数据注释，同时满足 OpenSpec 进度追踪和 Superpowers 执行编排的需求
- **新增 `config.yaml` 配置项**：`phase_skills`（OpenSpec 阶段 → Superpowers Skill 映射）、`wiki_distill.enabled`（archive 阶段是否提示蒸馏）
- **升级 `apply` 阶段 instruction**：OpenSpec 管理流程完整性（进度追踪、审查门禁），Superpowers follow Spec 驱动执行（子代理编排、TDD、调试）
- **Skill 行为变更**：`openspec-explore` 增加 wiki 查询交互，`openspec-archive-change` 增加 distill 询问逻辑

## Capabilities

### New Capabilities
- `superspec-schema`: 定义 superspec 工作流 Schema，包含融合 tasks 制品、phase_skills 映射、wiki_distill 配置
- `task-superpowers-fusion`: tasks.md 融合结构规范，定义 `@superpowers` 元数据字段（strategy、parallelism、depends_on、review_gate、risk、fallback）
- `phase-skill-mapping`: OpenSpec 阶段到 Superpowers Skill 的映射配置规范
- `wiki-distill-integration`: archive 阶段知识蒸馏的触发和交互规范

### Modified Capabilities
<!-- 无现有 capability 需要修改 -->

## Impact

- **Schema 层**：`schema.yaml` 新增 `superspec` schema，`templates/tasks.md` 重写为融合结构
- **配置层**：`openspec/config.yaml` 新增 `phase_skills`、`wiki_distill` 配置节
- **Skill 层**：`openspec-explore`、`openspec-archive-change` 行为增强
- **不影响**：现有 `spec-driven` schema 和制品模板保持兼容
