## ADDED Requirements

### Requirement: superspec Schema 定义
superspec Schema SHALL 基于 `spec-driven` 扩展，保持原有 DAG（proposal → specs → design → tasks → apply → archive）不变。

#### Scenario: Schema 文件结构
- **WHEN** 用户 fork `spec-driven` 创建 `superspec` schema
- **THEN** `schema.yaml` 包含 `name: superspec`，artifact 列表与 `spec-driven` 一致

### Requirement: apply 阶段集成 Superpowers
apply 阶段的 instruction SHALL 描述 OpenSpec 管理流程完整性、Superpowers 驱动执行的双轨模式。

#### Scenario: apply instruction 包含职责分工
- **WHEN** agent 读取 apply 阶段的 instruction
- **THEN** instruction 明确声明 OpenSpec 管理进度和审查、Superpowers follow Spec 执行

### Requirement: config.yaml 扩展
`openspec/config.yaml` SHALL 支持 `phase_skills` 和 `wiki_distill` 配置节。

#### Scenario: phase_skills 映射声明
- **WHEN** agent 进入某个 OpenSpec 阶段
- **THEN** agent 读取 `phase_skills` 映射，加载对应的 Superpowers Skill

#### Scenario: wiki_distill 开关控制
- **WHEN** archive 阶段完成
- **THEN** 系统检查 `wiki_distill.enabled` 决定是否询问用户执行蒸馏
