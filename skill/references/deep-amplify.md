# Deep Amplify — 深度放大

## 适用场景

- 复杂的多模块项目
- 需要架构决策
- 涉及多个子系统或团队
- 用户自己也还在理清思路
- 从零开始的项目

## 输出模板

> **角色定位 / Required Expertise**（建议填写）
> 你是一个 XXX。请从 XXX 视角处理该任务。

```markdown
## Agent-Ready Task Brief：[项目/任务名称]

### Goal
（一句话说清最终要达成什么）

### Background
（问题背景、动机、现状、目标状态。不仅字面意思，还包含深层动机。）

### Task Scope
（整体范围 + 每阶段的子范围）

### Non-goals
（明确不做的事，防止过度扩展）

### Assumptions
- 假设 1（为什么这样假设）
- 假设 2

### Open Questions
- 不能擅自决定的问题（最多 3 个；如果超过，说明需要专门的需求澄清对话）

### Suggested Approach
（Deep Amplify 允许使用 phase 分组表达多阶段路径。每个 phase 内部仍必须使用编号列表，从 1 开始连续递增，子 bullet 挂父级步骤下。）

#### Phase 1：[名称]
1. 步骤 1
2. 步骤 2
   - 子说明（挂在步骤 2 下）

#### Phase 2：[名称]
1. 步骤 1
2. 步骤 2
...

### Deliverables
- 每阶段的交付物及其形态

### Acceptance Criteria
- 整体验收标准
- 每阶段验收标准

### Risk / Permission Notes
| 风险 | 概率 | 影响 | 缓解 |
|---|---|---|---|
| ... | ... | ... | ... |

### Final Response Format
（按阶段汇报：Phase N 完成 → 总结 → 下一步 → 需要用户确认的事项）
```

## 使用建议

- 只在任务确实复杂时使用
- 不要过度放大简单任务
- 如果用户指令太模糊到无法开始，先用 Open Questions 列出 3 个关键问题
- 每个 Phase 可以单独生成一份 Standard Amplify brief
