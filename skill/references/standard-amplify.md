# Standard Amplify — 标准任务委托书

## 适用场景

- 常规开发任务
- 中等复杂度
- 涉及多个步骤或组件
- 需要明确边界和验收标准

## 输出模板

可选前置（仅在有帮助时）：

```markdown
> **角色定位 / Required Expertise**（可选）
> 请从 XXX 专业视角处理该任务。
（不写 Agent 名称，不写成"你是 Claude Code / Codex / Hermes"。只描述任务所需的专业判断视角。不需要时省略。）
```

核心结构：

```markdown
## Agent-Ready Task Brief：[任务简述]

### Goal
（最终要达成什么结果。尽量短，1-2 句话。不要展开背景或执行方法。）

### Background
（为什么要做、已有上下文、用户意图背后的场景。不要重复 Goal。）

### Task Scope
（涵盖范围 + 明确边界。包含什么、不包含什么。）

### Non-goals
（明确不做的事，防止 Agent 范围蔓延。）

### Assumptions
- 假设 1（为什么这样假设）

### Open Questions（可选）
- 不能擅自决定、需要用户确认的问题（最多 3 个）
（没有关键缺失信息时直接省略此字段，不要硬填占位内容。）

### Suggested Approach
1. 步骤 1
2. 步骤 2

**格式化约束**：编号必须从 1 开始连续递增；子 bullet 必须挂父级编号下；不允许孤立缩进 bullet。

### Deliverables
- 具体交付物及其形态

### Acceptance Criteria
- [ ] 可验证的标准 1
- [ ] 可验证的标准 2

### Risk / Permission Notes
- 是否涉及文件修改、删除、外部调用、密钥等风险

### Final Response Format
（任务完成后如何汇报。默认骨架：）
1. Summary — 1-3 句话
2. Deliverables — 本次产出
3. Key Findings / Changes / Plan — 核心内容
4. Verification / Acceptance Check
5. Open Questions / Next Steps — 只在需要时列出
```

## Goal vs Background 边界

- **Goal**：回答"最终要达成什么结果"，1-2 句话，不展开背景和原因
- **Background**：回答"为什么要做、有什么上下文"，不要重复 Goal

## 字段可省略规则

P0（必须优先保留）：Goal / Task Scope / Non-goals / Deliverables / Acceptance Criteria / Risk Notes（涉及风险时）
P1（可选省略）：Background / Assumptions / Open Questions / Suggested Approach / Final Response Format
Open Questions 没有关键缺失信息时省略，不要硬填。

## 使用建议

- 不默认绑定 GitHub、PR、commit、push
- 保持简洁，每字段 2-5 条
- Role：仅在有帮助时出现，不编号
