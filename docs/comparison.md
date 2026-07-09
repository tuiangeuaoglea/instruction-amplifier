# 概念对比：Instruction Amplifier vs 其他

## 和 Prompt Optimizer 的区别

| 维度 | Prompt Optimizer | Instruction Amplifier |
|---|---|---|
| **做什么** | 优化提示词的措辞、结构、token 效率 | 把短指令转化成结构化任务委托书 |
| **输入** | 一个 prompt | 用户的一句短意图 |
| **输出** | 优化过的 prompt | 包含目标、假设、约束、验收标准的任务 brief |
| **解决什么问题** | prompt 写得好不好 | 用户说不说得清楚 |
| **典型工具** | PromptPerfect, Promptable | Instruction Amplifier |
| **关注点** | 措辞、格式、token 成本 | 可执行性、边界清晰度 |

**核心区别**：Prompt Optimizer 假设用户已经知道要什么，只是写得不够好；Instruction Amplifier 假设用户只知道大概意图，需要帮 TA 想清楚。

## 和 Prompt Expander 的区别

| 维度 | Prompt Expander | Instruction Amplifier |
|---|---|---|
| **做什么** | 把短 prompt 扩展成更长的 prompt | 把短意图转化成结构化的任务委托书 |
| **输出形态** | 一段更长的文字 | 结构化的模块（目标/假设/约束/验收标准） |
| **扩展方向** | 横向（更多细节、例子） | 纵向（补齐任务成功所需的结构） |
| **问题** | 容易把模糊变啰嗦 | 保持简洁，只补必要信息 |

**核心区别**：Prompt Expander 是"把一句话变成一段话"；Instruction Amplifier 是"把一句话变成一个可执行的任务定义"。

## 和 Spec-Driven Development 的区别

| 维度 | Spec-Driven Development | Instruction Amplifier |
|---|---|---|
| **粒度** | 完整的产品规格 | 单个任务 |
| **产出** | PRD、技术规格、API 定义 | 任务委托书 |
| **流程** | 正式的需求 → 设计 → 开发流程 | 即时的"意图 → brief"转换 |
| **适用阶段** | 项目级、功能级 | 任务级 |

**核心区别**：Spec-Driven Development 是项目/功能级别的正式流程；Instruction Amplifier 是任务级别的即时工具。

**互补关系**：如果已有 spec，Instruction Amplifier 可以把 spec 中的一段需求放大成具体任务 brief。

## 和 Task Management Tool 的区别

| 维度 | Task Management Tool (Jira/Linear) | Instruction Amplifier |
|---|---|---|
| **做什么** | 管理任务的状态、分配、进度 | 放大任务的定义 |
| **任务来源** | 人手动创建 | 从短意图自动生成 |
| **输出** | 任务卡片、看板、燃尽图 | 结构化的任务委托书 |
| **生命周期** | 跟踪任务从创建到完成 | 只在任务创建阶段起作用 |

**核心区别**：Task Management Tool 管理"任务怎么做"；Instruction Amplifier 定义"任务是什么"。

**互补关系**：Instruction Amplifier 的输出可以直接粘贴到 Jira/Linear 中作为任务描述。

## 和 Coding Agent 的区别

| 维度 | Coding Agent (Claude Code/Cursor) | Instruction Amplifier |
|---|---|---|
| **做什么** | 执行代码任务 | 放大任务定义 |
| **角色** | 执行者 | 信息补充者 |
| **输入** | 任务描述 | 用户意图 |
| **输出** | 代码/PR/修改 | 任务委托书 |

**核心区别**：Coding Agent 是执行任务的；Instruction Amplifier 是在执行前帮你把任务定义清楚。

**互补关系**：Instruction Amplifier 的输出是 Coding Agent 的理想输入。两者是上下游关系。

## 和 Agent Orchestration Framework 的区别

| 维度 | Agent Orchestration | Instruction Amplifier |
|---|---|---|
| **做什么** | 调度多个 Agent 协作完成复杂任务 | 放大单个任务的定义 |
| **层次** | 执行层（runtime） | 定义层（pre-runtime） |
| **典型工具** | LangGraph, CrewAI, AutoGen | Instruction Amplifier |

**核心区别**：Agent Orchestration 解决"多个 Agent 怎么配合"；Instruction Amplifier 解决"给 Agent 的任务怎么定义清楚"。

**互补关系**：放大后的任务委托书可以作为 orchestration 流程中某个 Agent 的任务输入。

---

## 一句话总结

**Instruction Amplifier 做的事，是所有这些工具都不做的事：在用户和 Agent 之间补一层「上下文生成」。**
