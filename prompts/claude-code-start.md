# Claude Code 启动 Prompt：继续开发 Instruction Amplifier

## 用途

将此 prompt 发给 Claude Code，让它继续开发 instruction-amplifier 项目。

---

## Prompt 内容

```text
你正在开发 instruction-amplifier（指令放大器）开源项目。

项目核心思想：把用户的短指令（一句话、模糊想法）放大成 AI Agent 可执行的结构化任务委托书。它不是 prompt optimizer，而是用户和 Agent 之间的"上下文生成层"。

项目位置：[项目路径]

请先阅读以下文件理解项目：
1. README.md — 整体定位
2. docs/product-definition.md — 产品定义
3. docs/design-principles.md — 设计原则
4. docs/roadmap.md — 当前路线图

然后根据路线图中的待办事项，或者我下面的具体指令，继续开发。

我的指令：[在此输入你的指令]
```

---

## 使用示例

```text
你正在开发 instruction-amplifier（指令放大器）开源项目...

我的指令：在 samples/ 里添加两个新样本：一个关于"帮我做数据迁移"，一个关于"帮我设计数据库表结构"。
```
