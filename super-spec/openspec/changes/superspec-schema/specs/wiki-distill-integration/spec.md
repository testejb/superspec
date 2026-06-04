## ADDED Requirements

### Requirement: wiki_distill 配置开关
`config.yaml` 中的 `wiki_distill.enabled` SHALL 控制 archive 阶段是否提示用户执行知识蒸馏。

#### Scenario: enabled 为 true
- **WHEN** `wiki_distill.enabled` 为 `true` 且 archive 阶段完成
- **THEN** agent 询问用户是否将本次变更的设计决策蒸馏到 OpenWiki

#### Scenario: enabled 为 false
- **WHEN** `wiki_distill.enabled` 为 `false` 且 archive 阶段完成
- **THEN** agent 静默跳过，不询问蒸馏

### Requirement: 蒸馏范围限定
wiki-distill SHALL 仅蒸馏当前 change 的设计决策，不扫描全项目。

#### Scenario: 提取当前 change 的待蒸馏标注
- **WHEN** 用户确认执行 wiki-distill
- **THEN** agent 读取当前 change 的 proposal.md 和 design.md，提取标注为 **待蒸馏** 的设计决策

### Requirement: explore 阶段 wiki 查询交互
openspec-explore Skill SHALL 在 explore 阶段提示用户是否查询 OpenWiki 获取历史经验。

#### Scenario: 提示 wiki 查询
- **WHEN** agent 进入 explore 阶段且识别到可查询的关键词
- **THEN** agent 展示建议的查询内容，询问用户是否查询 wiki 以及是否有补充
