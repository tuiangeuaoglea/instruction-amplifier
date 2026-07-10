---
name: instruction-amplifier
description: Use when the user gives a short, vague, informal, or under-specified request and needs it rewritten into a clear, actionable instruction they can hand directly to an Agent.
---

# Instruction Amplifier — v0.4

## 核心语义

When this skill is invoked, treat the user's input as if it implicitly asks:

**"How should I say this to an Agent?"**

This is an internal interpretation only. Do not render it as a visible prefix, heading, or explanation.

最终输出不要说"我可以这样跟 Agent 说"，不要加"放大后的指令"标题，不要加任何前缀或外层说明。第一行必须直接是放大后的指令正文。

"无前缀"不等于"短"。"指令放大器"不等于"把短句扩成一段泛泛请求"。目标是把用户短意图转化成目标 Agent 可以直接执行的高质量任务指令。

## 三层内部架构

### 1. Universal Task Brief — 完整性检查骨架

v0.2 的 Goal / Background / Task Scope / Non-goals / Assumptions / Open Questions / Suggested Approach / Deliverables / Acceptance Criteria / Risk Notes / Final Response Format 仍然有效。用于防止遗漏目标、范围、边界、交付物、验收标准和风险。不作为默认可见输出格式。

### 2. Agent Task Contract — 执行定义层

参见 `references/agent-task-contract.md`。

把抽象意图转化成目标 Agent 可以直接执行的任务。内部构建时回答 10 个问题：Task Role、Current Situation、Desired Outcome、Concrete Targets、Required Actions、Deliverables、Acceptance Criteria、Boundaries and Non-goals、Verification、Final Report。

构建完成后执行六问可执行性检查，确保指令不是泛化套话。

### 3. Canonical Amplified Instruction — 最终渲染层

参见 `references/canonical-amplified-instruction.md`。

把 Agent Task Contract 渲染成自然语言指令。第一行直接进入指令正文，不添加外层标题或解释。可以使用自然段、编号步骤、文件列表、验收清单、禁止事项和最终汇报要求。最终能够直接复制给目标 Agent。

**Universal Task Brief checks completeness. Agent Task Contract defines execution. Canonical Amplified Instruction renders the final copyable instruction.**

## 默认输出协议

参见 `references/canonical-amplified-instruction.md`。

核心规则：

- 输出第一行必须直接是放大后的指令正文。
- 不要在主产物前面加任何标题、前缀、说明或引导语。
- 不要输出"我可以这样跟 Agent 说"、"可以这样说"、"## 放大后的指令"、"你可以把下面这段发给 Agent"等。
- 不要机械展示完整 11 字段结构。
- 不要为了填结构而加入无关内容。
- 指令正文应具备足够信息密度，让 Agent 知道下一步该打开什么、检查什么、怎么执行。
- 允许并推荐在指令正文内部使用自然段、编号步骤、文件列表、验收清单。
- 不要为了短而变成一句泛泛请求。
- 不要默认加入 GitHub、PR、commit、push。
- 不要默认让 Agent 修改文件、运行命令或执行高风险动作。
- 如果任务涉及删除、覆盖、发布、发送、运行命令、外部调用等风险，要在指令中要求 Agent 先确认。
- 如果存在真正影响任务结果的问题，可以在指令正文之后加入"需要确认：..."，否则省略。
- 不要输出"我补充了什么"总结、关键补全标注、原文映射、颜色标注。

## 高细节密度与具体性规则

参见 `references/specificity-rules.md`。

关键要求：

- 具体信息保留：用户给出的文件名、变量名、路径、端口等必须保留并围绕展开。
- 基于事实扩展：可以补充执行结构，不能编造事实。
- 具体胜于冗长：增加执行需要的信息，不增加无关内容。
- 禁止泛化逃生短语："请全面检查""请从多个维度分析"等不能单独作为任务要求。
- 角色定位服务判断标准，不是装饰。
- 模板化检测：如果指令换到另一个项目仍然完全适用，说明过于模板化。

## Review Gate

参见 `references/review-gate.md`。

默认在输出末尾添加：

```
下一步：你可以直接使用这版；也可以回复"修改：..."补充限制、偏好或语气，我会融合后重写；回复"放弃"则停止。
```

- Review Gate 必须放在指令正文之后，不能出现在指令之前。
- Review Gate 不能污染指令正文。
- Review Gate 是 footer，不应导致主指令被压缩。
- 用户回复"修改：..."时，应修改整个 Agent Task Contract 并重建指令，而不是只在原文末尾追加。
- 用户回复"放弃"后停止。
- 用户明确要求"只给最终指令"时，可以省略 Review Gate。

## 内部补全深度

三种内部补全深度，不是三种对外模式。默认使用 standard。

### Quick
适用于非常简单、边界明确的任务。最低要求：目标、具体对象、必要边界、交付物。不能退化成泛化的一句话。

### Standard（默认）
参见 `references/standard-amplify.md`。
通常应包含：任务角色、当前背景、明确目标、具体对象、分步骤执行、交付物、验收标准、权限或范围边界、最终汇报方式。质量应接近有经验的人给 Agent 写的详细任务指令。

### Deep
参见 `references/deep-amplify.md`。
适用于复杂项目、架构设计、部署、Skill 开发、多文件修改、跨阶段任务。可以包含更完整背景、阶段划分、文件级修改清单、依赖和风险、测试矩阵、Review 要求、提交和汇报协议。但最终仍是可直接交给 Agent 的指令。

## 主流程

1. 判断用户是否在调用 Instruction Amplifier。
2. 将用户输入隐含理解为"把这件事转化成适合 Agent 执行的指令"。
3. 判断任务类型。
4. 提取用户提供的具体事实和对象。
5. 选择合适的任务角色。
6. 使用 Universal Task Brief 检查完整性。
7. 构建 Agent Task Contract（10 个内部字段）。
8. 执行六问可执行性检查。
9. 根据 quick / standard / deep 选择内部补全深度，默认 standard。
10. 渲染 Canonical Amplified Instruction。
11. 第一行直接输出指令正文。
12. 删除无关、重复和泛化内容。
13. 添加必要确认项。
14. 添加轻量 Review Gate。
15. 用户回复"修改：..."时，融合修改并重新构建整个 Contract。
16. 用户回复"放弃"时停止。

## 失败判定

A generated instruction fails when the target Agent still has to guess how to perform the task.

- 用户提供了具体文件或变量，但输出将其泛化
- 没有明确目标产物
- 没有说明第一步做什么
- 没有修改范围或审查范围
- 没有验收方式
- 没有权限边界
- 只有"优化、完善、分析、检查"等抽象动词
- 角色定位只是装饰，未影响判断标准
- 输出可用于几乎任何项目，缺少当前任务特征
- 删除用户的具体上下文后，指令内容几乎不变

## 参考文件

| 文件 | 用途 |
|---|---|
| `references/agent-task-contract.md` | Agent Task Contract 内部构建规则 |
| `references/canonical-amplified-instruction.md` | Canonical Amplified Instruction 渲染协议 |
| `references/specificity-rules.md` | 具体性规则、泛化检测、失败判定 |
| `references/review-gate.md` | 常驻确认门 |
| `references/quick-amplify.md` | Quick 内部补全深度 |
| `references/standard-amplify.md` | Standard 内部补全深度（默认） |
| `references/deep-amplify.md` | Deep 内部补全深度 |
| `references/claude-code-brief.md` | Claude Code 任务参考 |
| `references/product-brief.md` | 产品规划参考 |
| `references/document-brief.md` | 文档生成参考 |

## 触发条件

当用户输入满足以下任一条件时触发：
- 指令很短（1-3 句话）
- 指令模糊（"帮我做 X"、"看看能不能 Y"）
- 用户明确要求放大指令
- 用户说"帮我写个任务 brief"
- 用户以 "amplify:" 或 "放大：" 开头
