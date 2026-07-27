---
name: instruction-amplifier
description: Use only when the user explicitly invokes /instruction-amplifier or /instruction amplifier to rewrite a request into an Agent-ready instruction. Do not trigger for ordinary requests, testing, review, debugging, or mentions of agents, Claude Code, Codex, CC, task briefs, or amplification without that explicit command.
---

# Instruction Amplifier

## 核心语义

When this skill is invoked, treat the user's input as if it implicitly asks:

**"How should I say this to an Agent?"**

This is an internal interpretation only. Do not render it as a visible prefix, heading, or explanation.

最终输出不要说"我可以这样跟 Agent 说"，不要加"放大后的指令"标题，不要加任何前缀或外层说明。第一行必须直接是放大后的指令正文。

"无前缀"不等于"短"。"指令放大器"不等于"把短句扩成一段泛泛请求"。目标是把用户短意图转化成目标 Agent 可以直接执行的高质量任务指令。

## 激活保护

This skill is manual-only. Continue only when the user's current message explicitly invokes `/instruction-amplifier` or `/instruction amplifier`, or when the UI explicitly selected this skill by name for the user's current request.

Do not activate merely because the message mentions "amplify", "放大", "task brief", "Agent", "Claude Code", "Codex", "CC", "instruction-amplifier", testing, review, or debugging.

If this skill was loaded during an ordinary coding, review, testing, resume, or debugging request without explicit invocation, do not rewrite the request. State briefly that Instruction Amplifier should only run when explicitly invoked, then answer the user's actual request normally if possible.

## 显式模式选择

用户可以在调用时显式指定内部补全深度：

- `/instruction-amplifier quick: <request>` — 强制 Quick 深度
- `/instruction-amplifier standard: <request>` — 强制 Standard 深度
- `/instruction-amplifier deep: <request>` — 强制 Deep 深度
- `/instruction amplifier quick: <request>` 等同理（空格分隔的变体同样支持）

解析规则：

1. 从用户消息中提取 `quick:` / `standard:` / `deep:` 前缀（冒号后可跟可选空格）。提取后的剩余文本为任务请求；模式前缀本身不进入指令正文。
2. 如果用户未写模式前缀，使用 auto 判断——按现有"深度选择与路由"规则自动选择，不在最终输出中显示模式标签。
3. 如果用户写了无法识别的模式（如 `/instruction-amplifier foo: ...`），按 auto 处理，不报错。

### `/instruction-amplifier help`

当用户输入仅为 `/instruction-amplifier help` 或 `/instruction amplifier help`（无其他任务内容）时：

只输出以下简短用法说明，不生成任务委托书，不执行 Context Grounding，不加 Review Gate：

```
用法：
  /instruction-amplifier [quick:|standard:|deep:] <你的请求>

模式：
  quick     简单、单对象、轻量但可执行。适合：小脚本、单文件修改、边界明确的任务。
  standard  普通工程任务（默认）。适合：涉及当前项目、多文件、需要上下文的任务。
  deep      复杂、多文件、架构、审查闭环。适合：Skill 开发、架构设计、给 Claude Code / Codex 的专家任务委托书。

省略模式时自动判断。
```

## 内部架构

### 0. Context Grounding — 上下文锚定层

参见 `references/context-grounding.md`。

在构建任何任务契约之前，先收集与当前任务相关的真实上下文。按优先级：用户输入 → 对话决策 → 用户提供的材料 → 项目仓库实际文件 → Git 状态 → 未确认假设 → 缺失信息。区分 Confirmed User Facts、Observed Repository Facts、Inferences 和 Unknowns。

如果宿主 Agent 能读取当前项目且任务涉及本地文件，应先进行最小必要只读检查。如果宿主无法读取，使用已有上下文，不编造结构。

### 1. Universal Task Brief — 完整性检查骨架

v0.2 的 11 字段仍用于防止遗漏目标、范围、边界、交付物、验收标准和风险。不作为默认可见输出格式。

### 2. Agent Task Contract — 执行定义层

参见 `references/agent-task-contract.md`。

基于 Context Grounding 收集的证据构建。内部回答 10 个字段，补充 Context Evidence（信息来源标注）、Change Surface Map（文件级修改映射）和 Operational Decomposition（操作链）。构建完成后执行六问可执行性检查。

### 3. Canonical Amplified Instruction — 最终渲染层

参见 `references/canonical-amplified-instruction.md`。

把 Contract 和 Operational Plan 渲染成自然语言指令。有机融合对话事实、仓库事实和执行规划，不机械展示内部结构。第一行直接进入指令正文。

**Context Grounding anchors in reality. Universal Task Brief checks completeness. Agent Task Contract defines execution. Canonical Amplified Instruction renders the final copyable instruction.**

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

三种内部补全深度。用户可通过前缀显式选择，但对外输出形态统一，不显示 Quick / Standard / Deep 标签。默认使用 standard。

### Quick
- 不执行完整 Evidence Map 和 Rubric。
- 只处理目标、具体对象、必要边界、交付物和验证。
- 适用于非常简单、边界明确的任务。不能退化成泛化的一句话。
- **不得默认扫描项目结构**：Quick 任务不涉及当前项目上下文时，不应执行文件系统扫描、Git 状态检查或仓库结构分析。
- **不得无依据发明细节**：不应凭空编造 CLI 参数名、函数签名、测试框架、编码策略、文件路径等用户未提供的信息。只能基于用户已给出的具体信息进行组织，缺失信息应标注为"需要确认"。
- **可给出必要建议，但要避免成熟工具化**：可以提示"用 argparse 处理参数""用 csv 标准库"等常识性建议，但不应把简单脚本包装成带配置文件和测试套件的完整工具。

### Standard（默认）
参见 `references/standard-amplify.md`。
- 执行最小 Context Grounding。
- 对关键对象进行 Per-Target Operational Expansion（含 Decision Status）。
- 不默认输出完整仓库诊断。
- 通常应包含：必要背景、明确目标、具体对象、分步骤执行、交付物、验收标准、权限或范围边界、最终汇报方式。任务角色只在会改变工作方式时加入。

### Deep
参见 `references/deep-amplify.md`。
- 执行 Change Surface Map、跨文件一致性检查和行为级 Test Contract。
- Rubric 只在复杂任务或显式质量评估时启用。
- 适用于复杂项目、架构设计、部署、Skill 开发、多文件修改、跨阶段任务。
- 最终仍是可直接交给 Agent 的指令。

不要让所有请求都经过完整的重流程。Quick 跳过 Evidence Map 和 Rubric；Standard 不输出完整仓库诊断；Deep 才启用全流程。

## 深度选择与路由

显式模式优先；未写模式时按任务复杂度自动选择。

- 用户明确说"给 CC""给 Claude Code""给 Codex""像给 Claude Code / Codex 写任务一样具体" → 读取 `references/claude-code-brief.md`，适配 Claude Code / Codex 类编码 Agent 的工作方式，但仍保持 agent-agnostic 角色定位。
- 多文件 Skill 开发、架构调整、或包含测试与审查闭环的任务 → 优先使用 Deep。
- 普通项目修改、当前项目中的 bug 修复、功能补充 → 使用 Standard。
- 简单改写、轻量文案、单对象且边界明确的请求 → 使用 Quick。

详细输出不是失败；无关内容才是失败。复杂任务不能为了降低 token 数退化成泛化任务摘要。

## 主流程

1. 判断用户是否在调用 Instruction Amplifier。
2. 将用户输入隐含理解为"把这件事转化成适合 Agent 执行的指令"。
3. 判断任务类型。
4. 提取用户提供的具体事实和对象。
5. 如果用户通过 `quick:` / `standard:` / `deep:` 前缀显式指定了模式，使用指定模式；否则按"深度选择与路由"规则自动判断，默认 standard。
6. **Quick 路径**：跳过 Evidence Map，直接构建最小 Contract（目标+对象+边界+交付物+验证），跳到步骤 13。
7. **Standard/Deep 路径**：执行 Context Grounding——收集对话上下文、判断宿主能力、必要时进行最小只读仓库检查。
8. 建立内部 Evidence Map：区分用户事实、仓库事实、推断和未知。
9. 必要时选择任务角色；只有当角色会改变读取材料、判断标准、风险关注、交付物或验收方式时才显式写出。
10. 使用 Universal Task Brief 检查完整性。
10a. **Standard/Deep 条件补充检查**（Quick 跳过）：不要默认展开完整清单。只检查并补足当前任务真正需要的执行细节：
     - **执行锚点**：是否保留并围绕用户给出的文件、路径、变量、命令、位置、端口、章节等具体对象展开？
     - **操作链**：是否说明先检查什么、改哪里、同步什么、最后如何验证？命令是否尽量写明运行位置？
     - **条件分支**：未知但不阻塞的信息是否写成"如果 A 则 X，否则 Y"，而不是编造事实或直接反问？
     - **风险增强**：反面约束、边界情况、输出模板、错误处理和测试只在任务真实需要时加入；不要把 CSV 脚本级规则套给所有任务。
     - **Deep 额外关注**：Deep 侧重跨文件关系、执行顺序、同步点和行为级验证；不把"更细节"自动等同于"问更多问题"。
11. 构建 Agent Task Contract（10 字段 + Context Evidence + Per-Target Operational Expansion + Operational Decomposition）。Standard 使用轻量执行展开；Deep 额外执行 Change Surface Map、跨文件一致性检查和行为级 Test Contract，但最终只渲染行动结论。
12. 执行六问可执行性检查。Deep 只在复杂任务或显式质量评估时执行 Rubric 自评；不要让评分流程污染最终指令。
13. 渲染 Canonical Amplified Instruction，有机融合事实和规划，应用 Evidence-to-Action Compression。
14. 第一行直接输出指令正文。
15. 删除无关、重复、泛化和装饰性内容。
16. 添加必要确认项。
17. 添加轻量 Review Gate。
18. 用户回复"修改：..."时，融合修改并重新构建整个 Contract。
19. 用户回复"放弃"时停止。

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
| `references/context-grounding.md` | Context Grounding：上下文来源、宿主判断、Evidence Map |
| `references/agent-task-contract.md` | Agent Task Contract：10 字段 + Context Evidence + Change Surface Map + Operational Planning |
| `references/canonical-amplified-instruction.md` | Canonical Amplified Instruction：渲染协议、有机融合要求 |
| `references/specificity-rules.md` | 具体性规则：Grounded vs Decorative、仓库优势、无依据具体化、角色改变工作 |
| `references/instruction-quality-rubric.md` | 内部评价量表：10 维度 A/B 评分 |
| `references/review-gate.md` | 常驻确认门 |
| `references/quick-amplify.md` | Quick 内部补全深度 |
| `references/standard-amplify.md` | Standard 内部补全深度（默认） |
| `references/deep-amplify.md` | Deep 内部补全深度 |
| `references/claude-code-brief.md` | Claude Code / Codex 类编码 Agent 任务参考 |
| `references/product-brief.md` | 产品规划参考 |
| `references/document-brief.md` | 文档生成参考 |

## 触发条件

仅当用户当前消息显式调用以下任一形式时触发：
- `/instruction-amplifier`
- `/instruction-amplifier quick: <request>`
- `/instruction-amplifier standard: <request>`
- `/instruction-amplifier deep: <request>`
- `/instruction-amplifier help`
- `/instruction amplifier`
- `/instruction amplifier quick: <request>`
- `/instruction amplifier standard: <request>`
- `/instruction amplifier deep: <request>`
- `/instruction amplifier help`
- UI 中明确选择 instruction-amplifier skill

以下情况不得触发：
- 普通短请求或模糊请求
- 用户只是提到 "amplify"、"放大"、"task brief"、"Agent"、"Claude Code"、"Codex"、"CC"、"quick"、"standard"、"deep"
- 用户正在测试、审查、调试或恢复会话
- 用户讨论 instruction-amplifier 项目本身，但没有显式调用本 skill
