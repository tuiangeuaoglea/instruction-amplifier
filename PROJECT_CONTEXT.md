# PROJECT_CONTEXT.md — 项目上下文

本文档供 AI Agent 在参与本项目前阅读，确保所有协作者对项目有统一理解。

---

## Core Insight（核心洞察）

**现代 AI Agent 能处理很长的上下文，但用户日常给 AI 的指令仍然只有 1-3 句话。**

这不是模型能力问题——模型已经能理解和执行复杂任务了。这是**人机交互问题**：用户不会、也不应该为了使用 AI Agent 而学习写长 prompt。

## What This Project Is（本项目是什么）

**Instruction Amplifier（指令放大器）是架在用户和 AI Agent 之间的轻量级上下文生成层。**

它把用户的短意图（一句话、模糊想法、口语化需求）放大成结构化的任务委托书（Agent-Ready Task Brief），包含目标、假设、约束、执行协议和验收标准。

核心流程：

```text
Short Intent → Instruction Amplifier → Agent-Ready Task Brief
（短指令）        （指令放大器）             （可执行任务委托书）
```

## What This Project Is Not（本项目不是什么）

| 不是 | 为什么混淆 | 实际区别 |
|---|---|---|
| Prompt Optimizer | 都涉及"改进输入" | 我们做结构化，不做措辞优化 |
| Prompt Expander | 都把短变长 | 我们是纵向补齐结构，不是横向堆细节 |
| Coding Agent | 输出都可以给 Agent 用 | 我们生成委托书，不执行代码 |
| Agent Orchestration Framework | 都涉及多 Agent | 我们定义任务，不调度 Agent |
| Spec-Driven Development | 都产出结构化文档 | 我们是任务级即时工具，不是项目级正式流程 |

## Current Scope（当前范围 v0.1）

**Documentation-first。** 第一版产物：

```
README + docs + skill + samples + prompts + examples
```

具体：
- 核心概念和定位文档
- Claude Code Skill 原型（6 种放大模式）
- 8 个宽泛任务样本（含需求澄清等核心场景）
- 项目迭代启动 prompt
- 输出质量自查 prompt
- 3 个完整放大示例

## Design Principle（设计原则）

**只补任务成功所必需的上下文，不替目标 Agent 写死所有细节。**

- 能合理假设就先假设，并显式标注
- 缺失关键信息时最多问 3 个问题
- 输出是结构化委托书，不是超长 prompt
- 委托书能被 Claude Code、Cursor、OpenHands、ChatGPT 等工具直接使用

## Default Output Structure（标准输出结构）

```markdown
## 任务委托书：[简述]

### 1. 用户真实意图
### 2. 任务类型
### 3. 合理假设
### 4. 必要上下文
### 5. 任务边界
### 6. 非目标
### 7. 执行协议
### 8. 输出要求
### 9. 验收标准
```

## Current Priority（当前优先事项）

1. **项目开源定位清楚** — README 让别人 5 分钟内理解项目价值
2. **样本可复用** — 别人能照样本自己创建
3. **Skill 可测试** — 能实际放大一条短指令并验证质量
4. **差异化明确** — 不和 prompt optimizer / expander 混淆
5. **可迭代** — 项目结构清晰，能继续用 Claude Code 迭代

## Next Milestone（下一个里程碑 v0.2）

工具化：交互式 CLI（`ia` 命令）、更多平台 Skill 支持、样本库扩展到 20+。
