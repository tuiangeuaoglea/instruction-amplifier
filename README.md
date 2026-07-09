# Instruction Amplifier / 指令放大器

> **Turn short intent into agent-ready task briefs.**
> 把用户的一句话想法，放大成 AI Agent 可执行的任务委托书。

---

## 这是什么？

**Instruction Amplifier（指令放大器）是一个轻量级的上下文生成层，架在人和 AI Agent 之间。**

现代 AI Agent（如 Claude Code、Cursor、OpenHands、Codex、ChatGPT）已经能处理很长的上下文，但普通用户日常给 AI 的指令往往只有几句话。用户不会、也不愿意为了上下文写一篇长文。

**Instruction Amplifier 要解决的不是模型能力问题，而是用户和 Agent 之间的「上下文缺口」。**

| 没有指令放大器 | 有指令放大器 |
|---|---|
| "帮我写个网站" | 目标 → 假设 → 约束 → 执行协议 → 验收标准 |
| Agent 猜意图，偏差大 | Agent 拿到结构化委托书，稳定执行 |
| 反复沟通、纠正 | 一次到位 |
| 每次都要重新解释上下文 | 上下文封装在 brief 里，可复用 |

---

## 为什么长上下文模型仍然需要指令放大器？

长上下文 ≠ 长指令理解。

- **用户不会写长指令**：普通人的日常习惯是"帮我做 X"，不是"这是我的目标、约束、边界条件..."
- **模型猜意图 ≠ 理解意图**：模型能推测，但推测有偏差，偏差在执行中放大
- **上下文不等于结构化**：一段自由文本 ≠ 一份可执行的任务委托书
- **用户不需要知道 Agent 内部机制**：用户只需要说"我想要什么"，不需要知道怎么调度 Agent

---

## 和 Prompt Optimizer / Prompt Expander 的区别

| | Prompt Optimizer | Prompt Expander | **Instruction Amplifier** |
|---|---|---|---|
| **做什么** | 优化提示词的措辞和结构 | 把短 prompt 扩展成更长、更详细的 prompt | 把短指令转换成结构化的任务委托书 |
| **输出** | 优化过的提示词 | 更长的提示词 | 目标、假设、约束、执行协议、验收标准 |
| **面向谁** | 给 LLM 看的 prompt | 给 LLM 看的 prompt | 给 AI Agent（含执行能力）看的任务 brief |
| **关注什么** | 措辞、token 效率、输出质量 | 细节、上下文覆盖 | 可执行性、边界清晰、假设显式化 |
| **局限** | 仍然是 prompt 级别优化 | 把模糊变啰嗦，不解决结构化 | 不替 Agent 执行，只给委托书 |

**一句话区别：Prompt Optimizer 让你和 LLM 对话更高效；Instruction Amplifier 让你和 AI Agent 协作更高效。**

---

## 核心概念

```text
Short Intent  →  Instruction Amplifier  →  Agent-Ready Task Brief
（短意图）          （指令放大器）               （Agent 可执行的任务委托书）

用户输入：              放大器输出：
"帮我写个 PPT"    →    目标 / 任务类型 / 合理假设 / 上下文
                       边界 / 非目标 / 执行协议 / 验收标准
                       → 可直接粘贴给任何 AI Agent
```

---

## 适用场景

- 用 Claude Code / Cursor / OpenHands / Codex 做开发任务
- 用 ChatGPT / Claude 做产品规划、文档撰写、报告生成
- 把模糊的想法转化成清晰的开发任务
- 非技术用户需要和 AI Agent 协作
- 团队里有人擅长提需求，但不擅长写 prompt

## 不适用场景

- 你已经很清楚自己要什么，且能写出详细的 prompt
- 任务非常简单，不需要上下文（如"翻译这段文字"）
- 你在做纯创造性探索，方向本身就是不确定的
- 你需要的是 prompt 优化（措辞、token 效率），而不是任务结构化

---

## 快速使用

### 方式 1：直接用（零依赖）

把下面的 prompt 发给 Claude Code / ChatGPT / 任何 AI Agent：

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

### 方式 2：用 Claude Code Skill

将 `skill/SKILL.md` 的内容加载为 Claude Code 的 Skill，之后可以直接调用。

### 方式 3：手动参考

查看 `skill/references/` 中的放大模式，手动按模板填写。

---

## 示例

### 输入

```text
帮我写一个 Python 脚本，从 API 拉数据存到数据库。
```

### 输出（任务委托书）

```markdown
## 任务委托书：API 数据同步脚本

### 1. 用户真实意图
需要一个 Python 脚本，定期从外部 API 拉取数据，存入本地数据库，以便后续分析和查询。

### 2. 任务类型
数据同步脚本 / ETL 轻量版

### 3. 合理假设
- API 返回 JSON 格式数据
- 数据库为本地的 SQLite 或 PostgreSQL
- 需要基本的错误处理和重试机制
- 使用 requests 库调用 API

### 4. 必要上下文
- API URL 和认证方式需用户确认
- 数据库 schema 取决于 API 返回的数据结构
- 同步频率：建议默认每小时一次

### 5. 任务边界
- 包含：API 调用、数据解析、数据库写入、错误日志
- 不包含：API 本身开发、数据库运维、可视化 dashboard

### 6. 非目标
- 不处理实时流式数据
- 不做数据清洗/ETL 的高级转换
- 不包含 Web 界面

### 7. 执行协议
- 先用 requests 调通 API
- 解析 JSON 确定数据结构
- 设计数据库表
- 实现写入逻辑
- 加 try/except 和日志

### 8. 验收标准
- 能成功从 API 获取数据
- 数据正确写入数据库
- 网络异常时有重试
- 有基本的日志输出
```

---

## 项目结构

```text
instruction-amplifier/
├── README.md                          # 项目说明
├── LICENSE                            # MIT License
├── CONTRIBUTING.md                    # 贡献指南
├── docs/
│   ├── product-definition.md          # 产品定义
│   ├── design-principles.md           # 设计原则
│   ├── roadmap.md                     # 路线图
│   └── comparison.md                  # 概念对比
├── skill/
│   ├── SKILL.md                       # Claude Skill 定义
│   └── references/
│       ├── quick-amplify.md           # 轻度放大模式
│       ├── standard-amplify.md        # 标准任务委托书
│       ├── deep-amplify.md            # 深度放大模式
│       ├── claude-code-brief.md       # Claude Code 专用
│       ├── product-brief.md           # 产品/项目规划
│       └── document-brief.md          # 文档/PPT/报告
├── samples/
│   ├── build-project.md               # 构建项目
│   ├── analyze-repo.md                # 分析仓库
│   ├── fix-bug.md                     # 修复 Bug
│   ├── create-ppt.md                  # 创建 PPT
│   ├── write-doc.md                   # 撰写文档
│   ├── learning-plan.md               # 学习计划
│   ├── deploy-service.md              # 部署服务
│   └── clarify-requirements.md        # 需求澄清（核心样本）
├── prompts/
│   ├── claude-code-start.md           # 项目继续开发的启动 prompt
│   └── self-review.md                 # 输出质量自查 prompt
└── examples/
    └── short-to-brief.md              # 完整示例
```

---

## 路线图

见 [docs/roadmap.md](docs/roadmap.md)

### 短期（v0.1）

- [x] 项目骨架和文档
- [x] 核心概念定义
- [x] Claude Skill 原型
- [x] 8 个宽泛样本（含需求澄清等核心场景）
- [ ] 社区反馈收集

### 中期（v0.2）

- [ ] 交互式 CLI 工具（`ia` 命令）
- [ ] 更多 Skill 平台支持（Cursor、OpenHands）
- [ ] 样本库扩展到 20+
- [ ] 多语言模板

### 长期（v1.0）

- [ ] Web 界面（可选）
- [ ] 自定义模板系统
- [ ] 社区模板市场
- [ ] VS Code / JetBrains 插件

---

## 许可证

MIT License — 见 [LICENSE](LICENSE)

---

## 贡献

欢迎贡献！请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。

主要贡献方向：
- 添加更多样本
- 改进放大模板
- 适配更多 Agent 平台
- 翻译和本地化
