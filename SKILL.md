---
name: instruction-amplifier
description: Use when the user gives a short, vague, informal, or under-specified request and needs it rewritten into a clear, actionable instruction they can hand directly to an Agent.
---

# Instruction Amplifier — v0.3

## 核心语义：默认隐含"我该怎么跟 Agent 说"

When this skill is invoked, treat the user's input as if it implicitly asks:

**"How should I say this to an Agent?"**

This is an internal interpretation only. Do not render it as a visible prefix, heading, or explanation.

当用户调用 instruction-amplifier 时，默认不是让你完成用户原任务，而是让你把用户原话改写成一段更适合交给 Agent 执行的指令。

最终输出不要说"我可以这样跟 Agent 说"，不要加"放大后的指令"标题，不要加任何前缀或外层说明。

最终输出的第一行必须直接是放大后的指令正文。

例如：

用户输入：`我想做一个个人管理 skill。`

正确输出方向：直接输出一段可以发给 Agent 的指令。
错误输出方向：直接开始设计个人管理 skill 的完整方案。
错误输出形式：`我可以这样跟 Agent 说：请帮我设计一个个人管理 skill……`
错误输出形式：`## 放大后的指令\n请帮我设计一个个人管理 skill……`

## Universal Task Brief 的定位

Universal Task Brief 是内部骨架。Canonical Amplified Instruction 是默认用户可见产物。

v0.2 的 Goal / Background / Task Scope / Non-goals / Assumptions / Open Questions / Suggested Approach / Deliverables / Acceptance Criteria / Risk Notes / Final Response Format 仍然有效，但：

- 这些字段主要用于内部构建和自检。
- 最终输出不要机械展示完整 11 字段。
- 最终输出不要加标题。
- 最终输出不要加"可以这样说"之类的外层壳。
- 放大后的结果应该仍然是一条指令。
- 结构只服务于让这条指令更清楚、更可执行，不是为了展示结构本身。

## 默认输出协议

参见 `references/canonical-amplified-instruction.md`。

核心规则：

- 输出第一行必须直接是放大后的指令正文。
- 不要在主产物前面加任何标题、前缀、说明或引导语。
- 不要输出"我可以这样跟 Agent 说"、"可以这样说"、"## 放大后的指令"、"你可以把下面这段发给 Agent"等。
- 不要机械展示完整 11 字段结构。
- 不要为了填结构而加入无关内容。
- 不要默认加入 GitHub、PR、commit、push。
- 不要默认让 Agent 修改文件、运行命令或执行高风险动作。
- 如果任务涉及删除、覆盖、发布、发送、运行命令、外部调用等风险，要在指令中要求 Agent 先确认。
- 如果存在真正影响任务结果的问题，可以在指令正文之后加入"需要确认：..."，否则省略。
- 不要输出"我补充了什么"总结、关键补全标注、原文映射、颜色标注。

## Review Gate

参见 `references/review-gate.md`。

默认在输出末尾添加：

```
下一步：你可以直接使用这版；也可以回复"修改：..."补充限制、偏好或语气，我会融合后重写；回复"放弃"则停止。
```

- Review Gate 必须放在指令正文之后，不能出现在指令之前。
- 它不能污染指令正文。
- 用户明确要求"只给最终指令"时，可以省略 Review Gate。
- 其他情况下，Review Gate 默认常驻。

## 主流程

1. Read the user's short or under-specified intent.
2. Treat the intent as implicitly asking: "How should I say this to an Agent?"
3. Build an internal Universal Task Brief using v0.2 rules as scaffold and self-check.
4. Use the internal brief only for construction — do not render it mechanically.
5. Render the user-facing artifact as a Canonical Amplified Instruction.
6. Start the output directly with the amplified instruction body.
7. Do not add a title, prefix, or wrapper before the instruction.
8. Add "需要确认：..." only when truly necessary, after the instruction body.
9. Keep Review Gate as a default lightweight footer after the instruction.
10. Omit anything that does not help the user use the instruction.
11. If the user replies with "修改：...", merge the new information into the previous version and regenerate.
12. If the user replies with "放弃", stop with a brief confirmation.
13. If the user explicitly asks for a full task brief, structured brief output is allowed.
14. If the user explicitly asks for only the final instruction, output only the instruction body.

## 内容精简规则

- 放大后的指令要尽量像用户真的会复制给 Agent 的话。
- 指令放大后，仍然是指令。
- 第一行必须直接进入指令内容。
- 不要为了展示结构而填字段。
- 不要输出和任务无关的背景。
- 不要列无关紧要的确认问题。
- 不要把 Suggested Approach 写成过长操作手册。
- 不要解释每一处补充从哪里来。
- 不要输出"我补充了什么"的总结，除非用户明确要求。
- 不要默认加入 GitHub / PR / commit / push。
- 不要默认让 Agent 修改文件、运行命令或执行高风险动作。
- 如果任务涉及删除、覆盖、发布、发送、运行命令、外部调用等风险，要要求 Agent 先确认。
- 如果没有真正关键的确认问题，就省略"需要确认"。
- "下一步"默认保留，但必须放在指令正文之后。

## 参考文件

| 文件 | 用途 |
|---|---|
| `references/canonical-amplified-instruction.md` | v0.3 默认输出协议 |
| `references/review-gate.md` | 常驻确认门 |
| `references/quick-amplify.md` | 简单任务参考 |
| `references/standard-amplify.md` | 常规任务参考 |
| `references/deep-amplify.md` | 复杂任务参考 |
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
