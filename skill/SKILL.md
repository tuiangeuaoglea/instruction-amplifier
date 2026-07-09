---
name: instruction-amplifier
description: Use when the user gives a short, vague, informal, or under-specified request and needs it expanded into a clear, agent-ready task brief with goal, context, scope, assumptions, open questions, deliverables, acceptance criteria, and risk or permission boundaries.
---

# Instruction Amplifier — Claude Code Skill

## 概述

这个 Skill 把用户的短指令（一句话、模糊想法、口语化需求）放大成结构化的 AI Agent 任务委托书。

## 触发条件

当用户输入满足以下任一条件时触发：
- 指令很短（1-3 句话）
- 指令模糊（"帮我做 X"、"看看能不能 Y"）
- 用户明确要求放大指令
- 用户说"帮我写个任务 brief"

## 放大模式

根据用户指令的复杂度和场景，选择对应的放大模式：

| 模式 | 适用场景 | 参考文件 |
|---|---|---|
| **Quick Amplify** | 简单任务、单步操作 | `references/quick-amplify.md` |
| **Standard Amplify** | 常规任务、中等复杂度 | `references/standard-amplify.md` |
| **Deep Amplify** | 复杂项目、多步骤 | `references/deep-amplify.md` |
| **Claude Code Brief** | 给 Claude Code 的开发任务 | `references/claude-code-brief.md` |
| **Product Brief** | 产品/项目规划 | `references/product-brief.md` |
| **Document Brief** | 文档/PPT/报告生成 | `references/document-brief.md` |

## 核心规则

1. **不替执行 Agent 写死所有细节** — 任务委托书是框架，不是脚本
2. **只补任务成功所必需的上下文** — 不是所有信息都需要
3. **默认生成任务委托书，而不是超长 prompt** — 结构化 > 长度
4. **能合理假设就先假设，并显式写出来** — 假设必须标注为 Assumptions
5. **只有关键信息缺失时才问最多 3 个问题** — 归入 Open Questions
6. **输出要能被多种 Agent 工具使用** — agent-agnostic
7. **不默认绑定特定平台或工作流** — GitHub、PR、commit、push 不能成为默认流程；只能作为合理假设或具体示例出现
8. **host-agent-awareness 只用于判断能力边界** — 影响 Risk / Permission Notes 和 Final Response Format，不制造风格偏置

## 输出结构 — Universal Task Brief（v0.2）

可选前置：角色定位（不编号，仅在有帮助时出现）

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
（已有上下文、问题背景、用户意图。仅写任务成功所必需的关键背景。）

### Task Scope
（涵盖范围 + 明确边界。包含什么、不包含什么。）

### Non-goals
（明确不做的事，防止 Agent 范围蔓延。）

### Assumptions
- 假设 1（为什么这样假设）
- 假设 2
（所有不确定但可暂定的推断，必须显式标注。）

### Open Questions
- 不能擅自决定、需要用户确认的问题（最多 3 个）
（信息缺失到影响任务推进时才列出，不是所有不确定都列。）

### Suggested Approach
1. 建议步骤 1
2. 建议步骤 2
（给方向，不写死实现细节。）

### Deliverables
- 具体交付物及其形态（文件、文档、报告、配置等）

### Acceptance Criteria
- [ ] 可验证的标准 1
- [ ] 可验证的标准 2

### Risk / Permission Notes
- 是否涉及文件修改、删除、外部调用、密钥等风险
- 是否需要用户确认后才能执行

### Final Response Format
（任务完成后如何汇报：总结 → 修改清单 → 验证结果 → 手动步骤 → 下一步）
```

## 字段使用指南

| 字段 | 何时必须 | 何时可选 |
|---|---|---|
| Goal | 始终 | — |
| Background | 任务需要上下文才能理解 | 简单自明任务 |
| Task Scope | 始终 | — |
| Non-goals | 任务容易范围蔓延时 | 边界清晰时 |
| Assumptions | 有不确定信息时 | 所有信息确定时 |
| Open Questions | 关键信息缺失时 | 无需用户确认时 |
| Suggested Approach | 任务需要执行路径时 | 纯分析/审查任务 |
| Deliverables | 始终 | — |
| Acceptance Criteria | 始终 | — |
| Risk / Permission Notes | 涉及副作用时 | 纯信息任务 |
| Final Response Format | 复杂任务、需用户接手时 | 简单任务 |

## 使用方式

### 方式 1：作为 Claude Code Skill 加载

将此 Skill 加载到 Claude Code 后，用户可以直接说：
- "帮我放大：我想做个命令行工具"
- "amplify: 给我写个登录页面"

### 方式 2：手动使用

直接复制对应 `references/` 中的模板，手动填写。

### 方式 3：作为 prompt 使用

将以下 prompt 发给任何 AI Agent：

```text
请你作为 Instruction Amplifier，把我的短指令放大成一份结构化的任务委托书。

放大规则：
1. 不要替执行 Agent 写死所有细节
2. 只补充任务成功所必需的上下文
3. 默认生成任务委托书，而不是超长 prompt
4. 能合理假设就先假设，并显式写出来
5. 只有关键信息缺失时才问最多 3 个问题
6. 输出要能被 Claude Code、OpenHands、Cursor、Codex、ChatGPT 等工具使用

我的指令是：[你的短指令]
```
