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

可选前置：角色定位 / Required Expertise（不编号，仅在有帮助时出现）

```markdown
> **角色定位 / Required Expertise**（可选）
> 请从 XXX 专业视角处理该任务。
```

**Required Expertise 使用约束**：
- 只描述任务所需的**专业视角或判断标准**，不写成 Agent 身份
- 不出现 Agent 名称：不写"你是 Claude Code / Codex / Hermes"
- 不覆盖 Goal、Scope、Deliverables、Acceptance Criteria 等主结构字段
- 不让 brief 偏向当前宿主 Agent 的风格或默认行为
- 如果任务不需要特定专业视角，省略此字段

好的方向：
> Required expertise: open-source maintainer and technical documentation reviewer.

不好的方向：
> You are Claude Code, a local engineering agent. Modify files and commit changes.

核心结构：

```markdown
## Agent-Ready Task Brief：[任务简述]

### Goal
（最终要达成什么结果。尽量短，1-2 句话。不要展开背景、原因或执行方法。）

### Background
（为什么要做、已有上下文、用户意图背后的场景。不要重复 Goal。）

### Task Scope
（涵盖范围 + 明确边界。包含什么、不包含什么。）

### Non-goals
（明确不做的事，防止 Agent 范围蔓延。）

### Assumptions
- 假设 1（为什么这样假设）
（所有不确定但可暂定的推断，必须显式标注。）

### Open Questions（可选）
- 不能擅自决定、需要用户确认的问题（最多 3 个）
（只有存在"不能合理假设、且会影响任务结果"的缺失信息时才输出。如果没有关键问题，直接省略此字段，不要写"当前信息足够"等占位内容。）

### Suggested Approach
1. 建议步骤 1
2. 建议步骤 2
（给方向，不写死实现细节。）

**Suggested Approach 格式化硬约束**：
- 编号必须从 1 开始，连续递增，不允许跳号
- 子 bullet（`-`）必须挂在一个父级编号步骤下，不允许孤立缩进
- 不允许出现没有父级步骤的缩进 bullet
- 审查/分析类任务推荐结构：
  1. 获取并阅读材料全文
  2. 从以下维度逐项审查：
     - 维度 A
     - 维度 B
  3. 按严重程度标注问题
  4. 输出审查报告
n**Deep Amplify 例外**：复杂多阶段任务（Deep Amplify 模式）的 Suggested Approach 允许使用 phase 分组：
- 顶层使用 `#### Phase N：[名称]` 分组，不替代编号步骤
- 每个 phase 内部仍必须遵守格式化硬约束（编号从 1 开始、连续递增、子 bullet 挂父级）
- Phase heading 用于组织阶段边界，不是执行步骤本身

### Deliverables
- 具体交付物及其形态（文件、文档、报告、配置等）

### Acceptance Criteria
- [ ] 可验证的标准 1
- [ ] 可验证的标准 2

### Risk / Permission Notes
- 是否涉及文件修改、删除、外部调用、密钥等风险
- 是否需要用户确认后才能执行

### Final Response Format
（任务完成后如何汇报结果。默认骨架：）
1. Summary — 1-3 句话说明结果或判断
2. Deliverables — 列出本次产出内容
3. Key Findings / Changes / Plan — 根据任务类型呈现核心内容
4. Verification / Acceptance Check — 如何判断任务完成
5. Open Questions / Next Steps — 只在需要时列出
（可适配任务类型：review → Review Result / Issues / Recommendation；write → Draft / Notes / Next Steps；plan → Plan / Milestones / Risks / Next Steps。但顶层逻辑保持稳定。）
```

## Goal vs Background 边界规则

| | Goal | Background |
|---|---|---|
| 回答什么 | 最终要达成什么结果 | 为什么要做、已有上下文是什么 |
| 长度 | 1-2 句话 | 2-5 句话 |
| 包含 | 结果、产出 | 动机、场景、现状、深层需求 |
| 不包含 | 背景、原因、执行方法、隐性期待 | 不重复 Goal 已经说过的结果 |

## 字段可省略规则

Universal task brief 是推荐结构，**不是强制每次都输出完整 11 个字段**。可以省略或压缩字段，但必须保留任务成功所需的信息。

**必须优先保留（P0）**：
- Goal
- Task Scope
- Non-goals
- Deliverables
- Acceptance Criteria
- Risk / Permission Notes（当涉及风险时）

**可选字段（P1）**：
- Background — 任务自明时可省略
- Assumptions — 所有信息确定时可省略
- Open Questions — 没有关键缺失信息时省略，不要硬填
- Suggested Approach — 纯分析/审查任务可省略
- Final Response Format — 简单任务可省略

**仅在用户要求时（P2）**：
- 完整 11 字段输出

## 字段使用指南

| 字段 | 优先级 | 何时必须 | 何时可省略 |
|---|---|---|---|
| Goal | P0 | 始终 | — |
| Task Scope | P0 | 始终 | — |
| Non-goals | P0 | 始终 | — |
| Deliverables | P0 | 始终 | — |
| Acceptance Criteria | P0 | 始终 | — |
| Risk / Permission Notes | P0 | 涉及副作用时 | 纯信息任务 |
| Background | P1 | 任务需要上下文 | 简单自明任务 |
| Assumptions | P1 | 有不确定信息 | 所有信息确定 |
| Open Questions | P1 | 关键信息缺失 | 无需确认时（不要硬填） |
| Suggested Approach | P1 | 需要执行路径 | 纯分析/审查任务 |
| Final Response Format | P1 | 复杂任务、需用户接手 | 简单任务 |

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
