# 审查工作流

本文档定义 instruction-amplifier 项目的多 Agent 协作和审查流程。

---

## Agent 角色分工

### Claude Code — 主力开发

**适合做的：**
- 生成和修改项目文档
- 批量修改样本和模板
- 重构目录结构和文件组织
- 创建新的放大模式
- 质量自查（对照 quality-checklist）

**不适合做的：**
- 擅自动手做 Web App / CLI（除非路线图明确要求）
- 大规模改变项目定位

### Codex（OpenAI）— 未来工程主力

**未来适合做的：**
- CLI 工具开发（v0.2）
- Web 界面开发（v1.0）
- 自动化测试
- 代码重构
- PR review（代码层面）

**当前阶段：** 以 Claude Code 为主，Codex 可在 review 阶段参与。

### ChatGPT — 产品与内容审查

**适合做的：**
- 产品定位审查：项目是否偏离核心洞察？
- 样本质量审查：样本是否宽泛、可复用？
- README 审查：5 分钟内能理解项目吗？
- 路线规划：下一步优先做什么？
- 内容一致性检查

**使用方式：** 将需要审查的文件内容粘贴给 ChatGPT，附上审查维度，获取独立视角的反馈。

---

## GitHub 作为共同上下文

GitHub 仓库是所有 Agent 的**共享事实来源**：

- Claude Code 的修改推送到 GitHub
- Codex 从 GitHub 拉取最新代码
- ChatGPT 通过 GitHub URL 或粘贴内容获取审查材料
- PR 作为审查和讨论的载体

---

## 推荐协作流程

```text
1. 创建 feature branch
   git checkout -b feature/xxx

2. 小步提交
   git add <changed files>
   git commit -m "简明描述"

3. 推送并创建 PR
   git push origin feature/xxx
   gh pr create --title "..." --body "..."

4. PR review
   - Claude Code 自评
   - Codex review（未来）
   - ChatGPT 审内容/定位

5. 通过后合并
   gh pr merge --squash
```

---

## 不推荐的协作方式

❌ **不要把整段 Agent 输出当协作方式。** 即：
- 不要让 Claude Code 生成一大段文本，然后手动复制给 Codex
- 不要让 ChatGPT 输出修改建议，然后手动在文件中改

✅ **以 Git 和 PR 为中心协作。** 每次修改都有 commit、有 diff、可追溯、可 review。

---

## 当前阶段（v0.1）的简化流程

因为项目还是纯文档阶段，协作流程可以简化：

1. **Claude Code** 在本地生成/修改文档
2. **提交到 Git** 并推送到 GitHub
3. **ChatGPT** 在 PR 或文件级别做内容和定位审查
4. 根据反馈继续迭代

等 v0.2 引入 CLI 代码后，再加入 Codex 做代码级 review。

---

## 质量门禁

在合并任何 PR 前：

- [ ] 所有 Markdown 文件有一级标题
- [ ] 无敏感信息（API key、token、password、secret）
- [ ] 样本保持宽泛（无具体技术栈绑定）
- [ ] 新文件符合 AGENTS.md 规范
- [ ] 项目定位和 PROJECT_CONTEXT.md 一致
- [ ] 通过 quality-checklist 快速检查
