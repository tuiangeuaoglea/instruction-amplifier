# 路线图

## v0.1 — 项目骨架（当前）

**目标**：让人看懂这个项目在做什么。

- [x] 项目定位和核心概念文档
- [x] README 有吸引力，5 分钟内能理解
- [x] 和 prompt optimizer / expander 的差异化说明
- [x] Claude Skill 原型（`skill/SKILL.md`）
- [x] 7 个宽泛任务样本
- [x] 多种放大模式模板
- [x] 项目继续开发启动 prompt
- [x] 输出质量自查 prompt
- [ ] 发布到 GitHub
- [ ] 收集初期反馈

## v0.2 — 工具化

**目标**：不只是文档，能实际使用。

- [ ] 交互式 CLI 工具（`ia` 命令）
  - `ia "帮我写个爬虫"` → 输出任务委托书
  - `ia --mode deep "我要重构整个后台"` → 深度放大
  - `ia --platform claude-code "加个 API"` → Claude Code 专用格式
- [ ] 更多 Agent 平台 Skill 支持
  - Cursor Rules
  - OpenHands Skill
  - GitHub Copilot Instructions
- [ ] 样本库扩展到 20+
- [ ] 英文版本完整文档
- [ ] 简单的 Web 演示页面（可选）

## v0.3 — 生态

**目标**：有社区参与。

- [ ] 社区模板贡献机制
- [ ] 模板评分和推荐系统
- [ ] 多语言模板（中文 / 英文 / 日文）
- [ ] CI/CD 自动检查样本格式

## v1.0 — 成熟

**目标**：成为 AI Agent 生态的标准工具。

- [ ] VS Code 插件
- [ ] JetBrains 插件
- [ ] Web 界面（完整的模板管理和编辑）
- [ ] API 服务（可作为 MCP Server 使用）
- [ ] 自定义模板系统
- [ ] 企业版（团队共享模板、权限管理）

## 不确定的部分

以下方向需要根据社区反馈决定是否推进：

- 自动检测任务类型并选择放大模式
- 基于历史任务学习的个性化放大
- 与 Issue Tracker（Jira、Linear）集成
- 移动端 App

---

## 如何影响路线图

- 在 GitHub Issues 中提出建议
- 给现有 Issue 投票
- 提交 PR 实现路线图中的功能
