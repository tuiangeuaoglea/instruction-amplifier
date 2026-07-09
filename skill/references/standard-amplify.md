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
> 你是一个 XXX。请从 XXX 视角处理该任务。
```

核心结构：

```markdown
## Agent-Ready Task Brief：[任务简述]

### Goal
（一句话说清要完成什么）

### Background
（已有上下文、问题背景、用户意图。仅写关键背景。）

### Task Scope
（涵盖范围 + 明确边界。包含什么、不包含什么。）

### Non-goals
（明确不做的事，防止 Agent 范围蔓延。）

### Assumptions
- 假设 1（为什么这样假设）
- 假设 2

### Open Questions
- 不能擅自决定、需要用户确认的问题（最多 3 个）

### Suggested Approach
1. 建议步骤 1
2. 建议步骤 2

### Deliverables
- 具体交付物及其形态

### Acceptance Criteria
- [ ] 可验证的标准 1
- [ ] 可验证的标准 2

### Risk / Permission Notes
- 是否涉及文件修改、删除、外部调用、密钥等风险

### Final Response Format
（任务完成后如何汇报）
```

## 使用建议

- 大多数任务适用此模板
- 如果某个字段不适用，可以直接省略
- 保持简洁，每字段 2-5 条即可
- 不默认绑定 GitHub、PR、commit、push
