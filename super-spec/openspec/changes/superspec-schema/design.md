## Context

当前 OpenSpec 项目使用 `spec-driven` schema，包含 proposal → specs → design → tasks → apply → archive 六个 artifact。Superpowers 和 OpenWiki 作为独立系统运作，与 OpenSpec 无集成。本项目需要在不破坏现有 DAG 的前提下，通过扩展 Schema 和配置实现三系统集成。

## Goals / Non-Goals

**Goals:**
- 创建 `superspec` Schema，保持 `spec-driven` 的 DAG 不变
- 升级 `tasks.md` 为融合制品，同时满足 OpenSpec 进度追踪和 Superpowers 执行编排
- 在 `config.yaml` 中声明 phase_skills 映射和 wiki_distill 开关
- 升级 apply 阶段 instruction，明确 OpenSpec 管流程、Superpowers 管执行的职责分工
- 增强 explore 和 archive 阶段的 Skill 行为

**Non-Goals:**
- 不修改 `spec-driven` schema
- 不新增或删除 artifact
- 不修改 proposal.md、spec.md、design.md 模板
- 不实现 hook 系统（wiki-distill 人工触发）
- 不实现 wiki-context 作为显式 artifact

## Decisions

### 决策 1: tasks.md 使用 HTML 注释嵌入 Superpowers 元数据

**理由**: HTML 注释 (`<!-- -->`) 对 OpenSpec 的 checkbox 解析透明，不破坏 `apply.tracks` 的兼容性，同时为 Superpowers 提供结构化的执行元数据。

**备选方案**:
- YAML frontmatter：需要修改 OpenSpec 的 tasks.md 解析逻辑，侵入性大
- 独立 `plan.md` 文件：增加 artifact，偏离"最小变更"原则

### 决策 2: phase_skills 在 config.yaml 中声明

**理由**: 符合 OpenSpec "配置优于代码" 的扩展哲学。用户可在 `config.yaml` 中覆盖映射，无需修改 Schema。与 Superpowers 的指令优先级链（用户 > Skill > 系统）对齐。

**备选方案**:
- 在 schema.yaml 中硬编码：用户无法覆盖，灵活性差
- 在 Skill 文件中声明：Skill 不应感知 OpenSpec 阶段概念

### 决策 3: wiki-distill 人工触发，不依赖 hook

**理由**: OpenSpec 的 hook 系统成熟度不确定。人工触发让用户掌握控制权，避免自动蒸馏产生噪音。通过 `wiki_distill.enabled` 开关控制是否询问。

**备选方案**:
- post-archive hook 自动触发：依赖 hook 系统成熟度，用户失去控制
- 完全手动：用户可能忘记，飞轮断裂

### 决策 4: 保持 spec-driven DAG 不变

**理由**: 最小化变更范围。proposal → specs → design → tasks → apply → archive 的流程已被广泛验证，新增 artifact 会增加用户认知负担。

**备选方案**:
- 新增 plan artifact：增加 DAG 复杂度，且 plan 的语义与 design 重叠
- 合并 proposal + specs + design 为一个 artifact：过度简化，丢失结构化优势

## Risks / Trade-offs

- **[HTML 注释被误删]** → 在 tasks.md 模板中明确标注注释不可删除，apply 阶段 instruction 中强调
- **[phase_skills 映射不完整]** → 提供默认映射，用户可按需扩展
- **[wiki-distill 蒸馏质量依赖标注]** → 在 design.md instruction 中提示标注 **待蒸馏** 的设计决策
- **[tasks.md 融合结构增加复杂度]** → 简单变更可省略 @superpowers 注释，保持向后兼容

## Open Questions

- `@superpowers` 元数据字段是否需要版本化（如 `@superpowers/v2`）以支持未来扩展
- `phase_skills` 是否应支持条件映射（如"仅在 TDD 项目中加载 test-driven-development"）
- wiki-distill 的蒸馏结果是否需要人工审核后才能写入 wiki
