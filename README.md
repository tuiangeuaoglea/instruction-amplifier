# Instruction Amplifier

<p align="center">
  <img src="assets/hero.png" alt="Instruction Amplifier banner" width="100%" />
</p>

<p align="center">
  <strong>把一句模糊需求，放大成 Agent 可以直接执行的任务指令。</strong><br>
  <span>Turn a rough one-line request into an agent-ready task brief.</span>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/License-MIT-green.svg"></a>
  <img alt="Claude Code skill" src="https://img.shields.io/badge/Claude%20Code-skill-blue">
  <img alt="Evaluation" src="https://img.shields.io/badge/evaluation-18%2F18%20passed-brightgreen">
  <img alt="Contributions welcome" src="https://img.shields.io/badge/contributions-welcome-orange">
</p>

<p align="center">
  <a href="#中文">中文</a> · <a href="#english">English</a> · <a href="#一起完善这个项目">Contribute</a>
</p>

---

## 中文

Instruction Amplifier 是一个面向 Claude Code 优先设计、也适合 Codex 类编程 Agent 的 skill。它解决的是一个很常见的小痛点：你知道自己想让 Agent 做什么，但只能说出一两句很短、很模糊的话。

它不会替你执行任务，而是把短需求改写成更具体、更可执行、更少猜测的 Agent 指令：该看哪些文件、搜索哪些变量、在哪运行什么命令、修改范围是什么、如何验证、哪些动作不能擅自做。

### 为什么需要它

很多 Agent 任务失败，不是因为 Agent 不够聪明，而是因为指令里缺少执行锚点。

```text
修一下登录页按钮点击没反应的问题
```

会被放大成类似这样的任务委托：先搜索登录页相关文件，检查点击事件、disabled/loading 状态、处理函数、表单校验、API 请求和路由跳转；如果找不到登录页，停止并报告；修复后验证正常、异常和网络失败场景；不要默认 commit / push / PR。

它的目标不是“把 prompt 写长”，而是把人的稀疏意图整理成 Agent 可以执行的任务契约。

### 核心能力

- 保留具体对象：文件名、变量、命令、路径、端口、章节不会被泛化掉。
- 补足操作细节：告诉 Agent 先看哪里、搜什么、改哪里、怎么验收。
- 少问问题：即使是 Deep 模式，也优先把未知信息写成条件分支，而不是开场问卷。
- 避免模板化：边界、反面约束、错误处理和测试只在真正需要时加入。
- 角色不装饰：只有当“作为某角色”会改变判断标准时，才加入角色设定。
- 风险边界清晰：不会默认要求 commit、push、创建 PR、删除、发布或覆盖数据。
- 可评测：内置人工评测矩阵和 Claude Code fresh-context 评测报告。

### 安装

把仓库克隆到 Claude Code 的 skills 目录：

```bash
cd ~/.claude/skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git
```

Windows PowerShell：

```powershell
cd $env:USERPROFILE\.claude\skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git
```

可选：安装 Quick / Standard / Deep 三个快捷入口。

```bash
cd ~/.claude/skills/instruction-amplifier
bash install.sh
```

Windows：

```bat
cd %USERPROFILE%\.claude\skills\instruction-amplifier
install.bat
```

重启 Claude Code 后即可使用。

### 使用

```text
/instruction-amplifier [quick:|standard:|deep:] <你的需求>
```

也支持空格形式：

```text
/instruction amplifier [quick:|standard:|deep:] <你的需求>
```

| 模式 | 适合 | 输出倾向 |
|---|---|---|
| `quick:` | 简单文本、单文件、小脚本、边界明确的小任务 | 轻量但不泛化 |
| `standard:` | 普通工程任务、bug 修复、功能补充、需要项目上下文 | 默认模式，补足操作细节 |
| `deep:` | 多文件、架构调整、skill 开发、部署、高风险任务 | 更完整的执行链和验证契约 |
| 省略 | 不确定时 | 自动按复杂度选择 |

### 示例

```text
/instruction-amplifier quick: 把 README 里的安装说明改清楚一点
```

```text
/instruction-amplifier standard: 修一下登录页按钮点击没反应的问题
```

```text
/instruction-amplifier deep: 把权限判断从各个页面里抽出来，统一成一个可复用的 guard
```

```text
/instruction-amplifier standard: 详细一点：帮我优化这个 CLI 工具的错误提示
```

输入：

```text
/instruction-amplifier quick: 把 config/deploy.yaml 里的 SERVICE_PORT 改成 8080，并检查 README 里的端口说明
```

可能输出：

```text
修改 config/deploy.yaml 中的 SERVICE_PORT，将其值改为 8080，并同步检查 README 中所有端口说明是否仍然一致。
先围绕 SERVICE_PORT 和 8080 搜索相关引用；优先修改 config/deploy.yaml，只在 README 中存在旧端口说明时同步更新文档。不要改动其他配置项，也不要推断新的部署环境。
验收方式：确认 config/deploy.yaml 中 SERVICE_PORT 为 8080，README 中不再出现与该配置冲突的端口说明。
完成后汇报修改了哪些位置，以及是否发现其他端口引用需要用户确认。不要默认 commit、push、创建 PR 或 merge。
```

### 工作原理

Instruction Amplifier 内部有三层：

1. Context Grounding：先锚定用户原话、对话事实和可读取的项目上下文。
2. Agent Task Contract：内部构建目标、范围、边界、执行顺序、验证和风险约束。
3. Canonical Amplified Instruction：把内部契约渲染成可以直接发给 Agent 的自然语言指令。

最终输出不会机械展示内部表格，也不会说“我可以这样跟 Agent 说”。第一行就是可复制的指令正文。

### 评测

项目内置人工评测资料：

- [`tests/manual-evaluation-matrix.md`](tests/manual-evaluation-matrix.md)：18 个覆盖 Quick / Standard / Deep / Auto routing 的测试 case。
- [`tests/claude-code-evaluation-run-2026-07-27.md`](tests/claude-code-evaluation-run-2026-07-27.md)：Claude Code fresh-context 盲测报告。
- [`tests/claude-code-evaluation-retest-2026-07-27.md`](tests/claude-code-evaluation-retest-2026-07-27.md)：边缘 case 复测报告。

当前评测结论：18/18 case 通过。旧问题如 Deep 问卷化、CSV 规则外溢、强制边界大清单、默认 commit/push/PR 均未复现。

### 适合谁

- 经常给 Claude Code / Codex / 其他编程 Agent 派任务的人。
- 想把模糊需求转成清晰任务委托的人。
- 在团队里沉淀 Agent 工作流的人。
- 正在开发、测试、审查 Agent skill 的人。

### 不适合什么

- 它不替你执行任务，只生成更好的 Agent 指令。
- 它不会凭空知道你没提供、仓库也无法确认的事实。
- 它不应该被自动触发；只有显式调用 `/instruction-amplifier` 时才运行。

### 项目结构

```text
instruction-amplifier/
├── SKILL.md
├── references/
│   ├── quick-amplify.md
│   ├── standard-amplify.md
│   ├── deep-amplify.md
│   └── ...
├── tests/
│   ├── manual-evaluation-matrix.md
│   └── claude-code-evaluation-*.md
├── install.sh
├── install.bat
└── assets/
    └── hero.png
```

### 一起完善这个项目

我很希望这个项目不是一个“个人 prompt 收藏夹”，而是一个可以被真实任务反复打磨的开源 skill。最有价值的贡献通常不是抽象建议，而是真实失败样本：短指令是什么、放大后的指令是什么、Agent 在哪里跑偏、你希望它补充或避免什么。

欢迎提交：

- 新的真实测试 case，尤其是文档、数据处理、前端、后端、部署、重构、代码审查、非代码写作任务。
- 对 `quick` / `standard` / `deep` 三种模式边界的改进。
- Claude Code、Codex 或其他 Agent 的 fresh-context 评测报告。
- 更好的安装说明、示例、翻译和文档润色。
- 让输出更自然、更少模板味、更能落地的规则改进。

建议贡献流程：

1. 先在 `tests/manual-evaluation-matrix.md` 添加或引用一个能暴露问题的 case。
2. 再修改最小相关规则文件，通常在 `references/` 下。
3. 用 fresh context 跑一遍对应 case。
4. 在 issue 或 PR 里贴出：原始短需求、生成结果、目标 Agent 的偏差、期望行为。

如果你只是想试用，也欢迎直接开 issue 丢一个“我平时不知道怎么写给 Agent 的短需求”。这类真实输入本身就很有价值。

---

## English

Instruction Amplifier is a Claude Code-first skill that is also useful for Codex-like coding agents. It turns a short, vague request into a concrete task brief an agent can actually execute.

It does not run the task for you. It rewrites the task so the next agent has clearer anchors: which files to inspect, what names to search for, which commands to run, what to change, how to verify the result, and which actions are out of scope.

### Why this exists

Many agent failures are not intelligence failures. They are instruction failures.

```text
Fix the login button. It does nothing when clicked.
```

A better agent-ready brief should mention where to search, what UI states to inspect, which handler/API/router paths might be involved, what to do if the login page cannot be found, how to validate the fix, and that the agent should not commit, push, or open a PR unless asked.

Instruction Amplifier is designed to preserve intent, add execution detail, and reduce guessing.

### Features

- Preserves concrete anchors: filenames, variables, commands, paths, ports, and section names.
- Adds operational detail: where to look first, what to search, what to change, and how to verify.
- Avoids question-heavy output: even Deep mode prefers conditional branches over long intake forms.
- Stays flexible: boundaries, negative constraints, error handling, and tests are added only when useful.
- Uses roles only when they change the evaluation standard.
- Makes risk boundaries explicit: no default commit, push, PR, delete, deploy, or overwrite.
- Includes a manual evaluation matrix and fresh-context Claude Code evaluation reports.

### Install

Clone this repository into your Claude Code skills directory:

```bash
cd ~/.claude/skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git
```

Windows PowerShell:

```powershell
cd $env:USERPROFILE\.claude\skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git
```

Optional: install the Quick / Standard / Deep shortcut skills.

```bash
cd ~/.claude/skills/instruction-amplifier
bash install.sh
```

Windows:

```bat
cd %USERPROFILE%\.claude\skills\instruction-amplifier
install.bat
```

Restart Claude Code after installation.

### Usage

```text
/instruction-amplifier [quick:|standard:|deep:] <your request>
```

Space-separated form is also supported:

```text
/instruction amplifier [quick:|standard:|deep:] <your request>
```

| Mode | Best for | Output style |
|---|---|---|
| `quick:` | Simple text edits, single-file changes, small scripts, clear boundaries | Lightweight but specific |
| `standard:` | Normal engineering tasks, bug fixes, feature additions, project-context work | Default mode with practical detail |
| `deep:` | Multi-file changes, architecture work, skill development, deployment, high-risk tasks | Fuller execution and verification contract |
| omitted | When unsure | Auto-routes by complexity |

### Examples

```text
/instruction-amplifier quick: Make the README installation section clearer
```

```text
/instruction-amplifier standard: Fix the login page button; clicking it does nothing
```

```text
/instruction-amplifier deep: Extract permission checks from pages into a reusable guard
```

```text
/instruction-amplifier standard: More detailed: improve the error messages in this CLI tool
```

Input:

```text
/instruction-amplifier quick: Change SERVICE_PORT in config/deploy.yaml to 8080 and check the README port docs
```

Possible output:

```text
Update SERVICE_PORT in config/deploy.yaml to 8080, then check every README port reference for consistency.
First search for SERVICE_PORT and 8080 across the repo. Modify config/deploy.yaml first, and only update README text if it contains an outdated or conflicting port reference. Do not change unrelated config values or infer a new deployment environment.
Verify that config/deploy.yaml now sets SERVICE_PORT to 8080 and that README no longer contains port guidance that conflicts with it.
When done, report the exact locations changed and whether any other port references need user confirmation. Do not commit, push, open a PR, or merge unless explicitly asked.
```

### Evaluation

This repository includes manual evaluation materials:

- [`tests/manual-evaluation-matrix.md`](tests/manual-evaluation-matrix.md): 18 cases across Quick, Standard, Deep, and Auto routing.
- [`tests/claude-code-evaluation-run-2026-07-27.md`](tests/claude-code-evaluation-run-2026-07-27.md): fresh-context Claude Code evaluation report.
- [`tests/claude-code-evaluation-retest-2026-07-27.md`](tests/claude-code-evaluation-retest-2026-07-27.md): retest report for edge cases.

Current result: 18/18 cases passed. Previously observed issues such as Deep mode becoming an intake questionnaire, CSV rules leaking into unrelated tasks, forced boundary checklists, and default commit/push/PR behavior did not reproduce.

### Contributing

I would love this to become more than a personal prompt collection. The best contributions are real task examples: the short request, the amplified instruction, where the target agent went wrong, and what behavior you expected instead.

Good first contributions:

- Add real-world test cases, especially for docs, data work, frontend, backend, deployment, refactoring, code review, and non-code writing tasks.
- Improve the boundary between `quick`, `standard`, and `deep`.
- Run fresh-context evaluations in Claude Code, Codex, or another coding agent and share the report.
- Improve install notes, examples, translations, and README clarity.
- Make the output feel more natural, less templated, and more executable.

Suggested contribution flow:

1. Add or reference a failing case in `tests/manual-evaluation-matrix.md`.
2. Change the smallest relevant rule file, usually under `references/`.
3. Re-run the relevant case in a fresh context.
4. Open an issue or PR with the original request, generated output, target-agent failure, and expected behavior.

If you only want to try it, opening an issue with a short request you often struggle to give agents is already helpful.

### License

MIT. See [`LICENSE`](LICENSE).
