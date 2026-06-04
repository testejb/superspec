## ADDED Requirements

### Requirement: phase_skills 配置结构
`config.yaml` 中的 `phase_skills` SHALL 是一个映射，key 为 OpenSpec 阶段名，value 为 Superpowers Skill 名称列表。

#### Scenario: explore 阶段映射
- **WHEN** agent 进入 explore 阶段
- **THEN** 加载 `phase_skills.explore` 中声明的 Skill（如 brainstorming、openspec-explore）

#### Scenario: apply 阶段映射
- **WHEN** agent 进入 apply 阶段
- **THEN** 加载 `phase_skills.apply` 中声明的 Skill（如 subagent-driven-development、test-driven-development、systematic-debugging、verification-before-completion）

#### Scenario: 用户覆盖映射
- **WHEN** 用户在 `config.yaml` 中修改 `phase_skills`
- **THEN** agent 使用用户定义的映射，而非默认映射

### Requirement: 阶段 Skill 加载时机
Agent SHALL 在进入每个 OpenSpec 阶段时自动加载对应的 Superpowers Skill。

#### Scenario: 阶段切换时加载
- **WHEN** agent 从 proposal 阶段切换到 specs 阶段
- **THEN** agent 卸载 proposal 阶段的 Skill，加载 specs 阶段的 Skill（如果配置了）
