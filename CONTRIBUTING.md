# Contributing to Instruction Amplifier

感谢你对 Instruction Amplifier 的关注！这个项目还处于早期阶段，非常欢迎各种形式的贡献。

## 贡献方式

### 1. 添加样本（最容易上手）

最好的贡献方式是添加更多「短指令 → 任务委托书」的样本。

格式参考 `samples/` 目录中的现有样本：
- 原始短指令
- 放大后的任务委托书
- 为什么这样放大
- 适合交给什么 Agent

### 2. 改进放大模板

`skill/references/` 中的模板可以持续优化：
- 让输出更结构化
- 适配更多 Agent 平台
- 优化不同任务类型的放大逻辑

### 3. 适配新平台

目前主要面向 Claude Code，欢迎适配：
- Cursor / OpenHands / Codex / Windsurf / GitHub Copilot

### 4. 翻译和本地化

帮助将文档翻译成其他语言。

### 5. 反馈和建议

通过 GitHub Issues 提交：使用场景建议、模板改进建议、Bug 报告、功能需求。

## 开发流程

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/amazing-idea`)
3. 提交更改 (`git commit -m 'Add amazing idea'`)
4. 推送到分支 (`git push origin feature/amazing-idea`)
5. 创建 Pull Request

## 内容规范

- 样本应该是宽泛的、不绑定具体技术栈
- 不要包含真实的 API key、token、password
- 中文和英文都可以，但尽量保持一致性
- Markdown 格式，使用 `##` 作为最高级标题

## 行为准则

- 尊重所有贡献者
- 建设性讨论
- 关注项目目标：把短指令放大成可执行任务委托书

## 许可证

所有贡献均以 MIT License 授权。
