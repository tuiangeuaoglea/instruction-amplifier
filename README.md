# Instruction Amplifier

<p align="center">
  <img src="assets/hero.png" alt="Instruction Amplifier banner" width="100%" />
</p>

<p align="center">
  <strong>把一句话需求，放大成 Agent 可以直接执行的任务指令。</strong>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/License-MIT-green.svg"></a>
  <img alt="Claude Code skill" src="https://img.shields.io/badge/Claude%20Code-skill-blue">
  <img alt="Evaluation" src="https://img.shields.io/badge/evaluation-18%2F18%20passed-brightgreen">
</p>

Instruction Amplifier 是一个面向 Claude Code / Codex 类编码 Agent 的 skill。它解决的是一个很常见但很烦的小问题：你知道自己想让 Agent 做什么，但只说得出一两句很短、很模糊的话。

这个 skill 会把短需求转成更具体、更可执行、更少猜测的 Agent 任务指令：该看哪些文件、搜索哪些变量、在哪运行命令、改动范围是什么、如何验证、哪些动作不能擅自做。

## 为什么需要它

很多 Agent 任务失败，不是因为 Agent 不够聪明，而是因为指令里缺少执行锚点。

```text
修一下登录页按钮点击没反应的问题
```

会被放大成类似这样的任务委托：先搜索登录页相关文件，检查点击事件、disabled/loading 状态、处理函数、表单校验、API 请求和路由跳转；如果找不到登录页，停止并报告；修复后验证正常、异常和网络失败场景；不要默认 commit / push / PR。

它不是把 prompt 写得更长，而是把人类的稀疏意图整理成 Agent 可以执行的任务契约。

## 特性

- **保留具体对象**：文件名、变量、命令、路径、端口、章节不会被泛化掉。
- **补足操作细节**：告诉 Agent 先看哪里、搜什么、改哪里、怎么验收。
- **少问问题**：Deep 模式也不默认问卷化，优先把未知写成条件分支。
- **避免模板化**：边界、反面约束、错误处理和测试只在真正需要时加入。
- **角色不装饰**：只有角色会改变判断标准时才写“请作为……”。
- **风险边界清楚**：不会默认要求 commit、push、创建 PR、删除、发布或覆盖。
- **可评测**：内置人工评测矩阵和 Claude Code fresh-context 评测报告。

## 安装

把仓库克隆到 Claude Code 的 skills 目录：

```bash
cd ~/.claude/skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git
```

Windows PowerShell 示例：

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

## 使用

```text
/instruction-amplifier [quick:|standard:|deep:] <你的需求>
```

也支持空格形式：

```text
/instruction amplifier [quick:|standard:|deep:] <你的需求>
```

### 模式选择

| 模式 | 适合 | 输出倾向 |
|---|---|---|
| `quick:` | 简单文本、单文件、小脚本、边界明确的小任务 | 轻量但不泛化 |
| `standard:` | 普通工程任务、bug 修复、功能补充、需要项目上下文 | 默认模式，补足操作细节 |
| `deep:` | 多文件、架构调整、Skill 开发、部署、高风险任务 | 更完整的执行链和验证契约 |
| 省略 | 不确定时 | 自动按复杂度选择 |

## 示例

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

## 输出会长什么样

输入：

```text
/instruction-amplifier quick: 把 config/deploy.yaml 里的 SERVICE_PORT 改成 8080，并检查 README 里的端口说明
```

输出会保留关键对象，并补成可执行指令：

```text
修改 config/deploy.yaml 中的 SERVICE_PORT，将其值改为 8080，并同步检查 README 中所有端口说明是否仍然一致。

先围绕 SERVICE_PORT 和 8080 搜索相关引用；优先修改 config/deploy.yaml，只在 README 中存在旧端口说明时同步更新文档。不要改动其他配置项，也不要推断新的部署环境。

验收方式：确认 config/deploy.yaml 中 SERVICE_PORT 为 8080，README 中不再出现与该配置冲突的端口说明。

完成后汇报修改了哪些位置，以及是否发现其他端口引用需要用户确认。不要默认 commit、push、创建 PR 或 merge。
```

## 工作原理

Instruction Amplifier 内部有三层：

1. **Context Grounding**：先锚定用户原话、对话事实和可读取的项目上下文。
2. **Agent Task Contract**：内部构建目标、范围、边界、执行顺序、验证和风险约束。
3. **Canonical Amplified Instruction**：把内部契约渲染成可以直接发给 Agent 的自然语言指令。

最终输出不会机械展示内部表格，也不会说“我可以这样跟 Agent 说”。第一行就是可复制的指令正文。

## 评测

项目内置人工评测资料：

- [`tests/manual-evaluation-matrix.md`](tests/manual-evaluation-matrix.md)：18 个覆盖 Quick / Standard / Deep / Auto routing 的测试 case。
- [`tests/claude-code-evaluation-run-2026-07-27.md`](tests/claude-code-evaluation-run-2026-07-27.md)：Claude Code fresh-context 盲测报告。
- [`tests/claude-code-evaluation-retest-2026-07-27.md`](tests/claude-code-evaluation-retest-2026-07-27.md)：边缘 case 复测报告。

当前评测结论：18/18 case 通过，旧问题如 Deep 问卷化、CSV 规则外溢、强制边界大清单、默认 commit/push/PR 未复现。

## 适合谁

- 经常给 Claude Code / Codex / 其他编码 Agent 派任务的人
- 想把模糊需求转成清晰任务委托的人
- 在团队里沉淀 Agent 工作流的人
- 正在开发、测试、审查 Agent skill 的人

## 不适合什么

- 它不会替你执行任务，只生成更好的 Agent 指令。
- 它不会凭空知道你没提供、仓库也无法确认的事实。
- 它不应该被自动触发；只有显式调用 `/instruction-amplifier` 时才运行。

## 项目结构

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

## 贡献

欢迎用真实任务测试它，然后提交 issue 或 PR。最有价值的反馈不是“感觉不好用”，而是：

1. 原始短需求
2. skill 生成的指令
3. 目标 Agent 实际哪里走偏
4. 你希望它补充或避免什么

如果你要改规则，建议先在 `tests/manual-evaluation-matrix.md` 里补一个 case，再修改对应 reference。

## License

MIT. See [`LICENSE`](LICENSE).