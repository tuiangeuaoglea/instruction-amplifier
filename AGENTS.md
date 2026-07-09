# AGENTS.md — AI Agent 协作者行为规范

本文档定义了 AI Agent（Claude Code、Codex、ChatGPT、Cursor 等）在参与 instruction-amplifier 项目时必须遵守的行为规则。

---

## 规则 1：当前阶段是 documentation-first

本项目 v0.1 以文档、skill、样本和 prompt 模板为核心。**除非用户明确要求，否则不要创建：**
- CLI 工具
- Web App
- npm package
- 数据库
- 复杂构建系统

## 规则 2：本项目不是 prompt optimizer

核心定位：**short intent → agent-ready task brief**（短意图到 Agent 可执行的任务委托书）。

不要将本项目描述或修改为 prompt optimizer、prompt expander、或任何形式的 prompt 优化工具。

## 规则 3：修改前先说明计划

在对文件进行实质性修改前，先简要说明：
1. 要改哪些文件
2. 为什么改
3. 改动后预期效果

简短、直接的修改可以跳过，但任何涉及多文件或结构性变化时必须先说明。

## 规则 4：样本要保持宽泛

`samples/` 中的样本不应写死具体技术栈。使用通用描述：
- ✅ "数据库"而非"PostgreSQL 14.3"
- ✅ "前端框架"而非"React 18 + Next.js 14"
- ✅ "LLM API"而非"OpenAI GPT-4o"

## 规则 5：不要替执行 Agent 过度指定实现细节

任务委托书是框架，不是脚本。不要写死：
- 具体的 import 语句
- 完整的 API 调用代码
- 详细的数据库 schema

## 规则 6：每次改动后总结

每次修改完成后，用 2-3 行总结：
- 修改了哪些文件
- 为什么这样改
- 对项目有什么影响

## 规则 7：不要提交敏感信息

绝对禁止提交：
- API key、token、password、secret
- 真实 IP 地址（示例中的 192.168.x.x 除外）
- 个人邮箱、手机号
- 私钥（包括 SSH private key）

## 规则 8：优先小步修改

- 每次改动聚焦一个目标
- 不要一次性大规模重构
- 每个 commit 应该可以用一句话说清楚做了什么

## 规则 9：保持项目一致性

- 新文件应使用与现有文件相同的 Markdown 风格
- 中文文档沿用中文，英文文档沿用英文
- 最高级标题使用 `#`，次级使用 `##`
