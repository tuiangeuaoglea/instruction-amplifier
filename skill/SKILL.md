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
4. **能合理假设就先假设，并显式写出来** — 假设必须标注
5. **只有关键信息缺失时才问最多 3 个问题** — 避免无限追问
6. **输出要能被多种 Agent 工具使用** — 平台无关

## 输出结构（Standard Amplify）

```markdown
## 任务委托书：[任务简述]

### 1. 用户真实意图
（用户真正想要什么，可能比字面意思更深一层）

### 2. 任务类型
（开发 / 分析 / 文档 / 规划 / 调试 / 部署）

### 3. 角色定位 / Required Expertise
（这个任务需要 Agent 以什么角色或专业视角处理。
轻度："请从后端工程视角处理该任务。"
中度："你是一个资深后端工程师，请以这个角色完成该任务。"
重度："你是一个负责内部工具部署和安全边界设计的 DevOps 工程师。你不需要关心前端 UI。"
仅在有帮助时出现，不强制填写。）

### 4. 合理假设
- 假设 1（为什么这样假设）
- 假设 2

### 5. 必要上下文
- 技术栈 / 工具 / 环境
- 关键约束

### 6. 任务边界
- 包含：
- 不包含：

### 7. 非目标
（明确不做的事情）

### 8. 执行协议
1. 步骤 1
2. 步骤 2
3. ...

### 9. 输出要求
- 代码 / 文档 / 报告 / 配置

### 10. 验收标准
- [ ] 标准 1
- [ ] 标准 2

### 11. 平台适配
（如需要，针对特定 Agent 的格式调整）
```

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
