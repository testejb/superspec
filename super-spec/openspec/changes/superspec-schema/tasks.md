## Phase 1: Schema 定义

<!--
  @superpowers:
    strategy: sequential
    parallelism: none
    depends_on: none
    review_gate: Schema 结构审查（artifact 列表、apply 配置是否完整）
    risk: 低
    fallback: 无
-->

- [x] 1.1 创建 `superspec` schema：基于 `spec-driven` fork，保持 DAG 不变
- [x] 1.2 升级 `tasks` artifact 的 instruction，描述融合制品结构（checkbox + @superpowers 注释）
- [x] 1.3 升级 `apply` artifact 的 instruction，描述 OpenSpec 管流程 + Superpowers 管执行的双轨模式
- [x] 1.4 更新 `apply.requires` 和 `apply.tracks` 配置

## Phase 2: 模板升级

<!--
  @superpowers:
    strategy: sequential
    parallelism: none
    depends_on: Phase 1
    review_gate: 模板格式审查（checkbox 兼容性、@superpowers 字段完整性）
    risk: 低
    fallback: 无
-->

- [x] 2.1 重写 `templates/tasks.md` 为融合结构模板，包含 @superpowers 注释示例
- [x] 2.2 在 `templates/design.md` 中新增 Distillation Candidates 区域和 **待蒸馏** 标注说明

## Phase 3: 配置文件扩展

<!--
  @superpowers:
    strategy: sequential
    parallelism: none
    depends_on: Phase 2
    review_gate: 配置项语义审查（字段名、默认值、文档完整性）
    risk: 低
    fallback: 无
-->

- [x] 3.1 在 `openspec/config.yaml` 中新增 `phase_skills` 配置节，声明 explore/proposal/apply/archive 各阶段的 Skill 映射
- [x] 3.2 在 `openspec/config.yaml` 中新增 `wiki_distill.enabled` 配置项
- [x] 3.3 更新 `context` 字段，描述 Superspec 知识飞轮工作流约定
- [x] 3.4 新增 `rules` 配置，为 proposal 和 tasks 阶段添加规则约束

## Phase 4: Skill 行为增强

<!--
  @superpowers:
    strategy: parallel
    parallelism: full
    depends_on: Phase 3
    review_gate: Skill 行为审查（交互流程是否合理、是否破坏现有功能）
    risk: 中 - Skill 行为变更可能影响现有工作流
    fallback: 保留原有行为作为降级路径
-->

- [x] 4.1 增强 `openspec-explore` Skill：在 explore 阶段提示用户是否查询 wiki，展示建议的查询内容，询问用户是否有补充
- [x] 4.2 增强 `openspec-archive-change` Skill：读取 `wiki_distill.enabled`，为 true 时询问用户是否执行 wiki-distill，为 false 时静默跳过

## Phase 5: 验证与文档

<!--
  @superpowers:
    strategy: sequential
    parallelism: none
    depends_on: Phase 4
    review_gate: 端到端验证（完整流程走通、各阶段 Skill 正确加载）
    risk: 低
    fallback: 无
-->

- [x] 5.1 使用 `openspec schema validate superspec` 验证 Schema 语法和依赖完整性
- [x] 5.2 端到端验证：使用 superspec schema 创建一个测试 change，走通 explore → proposal → specs → design → tasks → apply → archive 完整流程
- [x] 5.3 验证 tasks.md 融合结构：确认 checkbox 可被 apply.tracks 解析，@superpowers 注释可被 Superpowers 读取
