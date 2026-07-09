# Skill 安装与使用指南

## 概述

Instruction Amplifier 的 Skill 位于仓库的 `skill/` 目录。它是一个 Claude Code 兼容的 Agent Skill，可以作为用户自定义 Skill 安装使用。

## 前置条件

- Claude Code（或其他支持自定义 Skill 的 Agent 工具）
- 本仓库已 clone 到本地

## 安装方式

### 方式 1：软链接（推荐）

软链接的优点：改仓库即改 Skill，无需手动同步。

```bash
# 创建软链接
mkdir -p ~/.claude/skills
ln -s /path/to/instruction-amplifier/skill ~/.claude/skills/instruction-amplifier
```

将 `/path/to/instruction-amplifier` 替换为你的实际仓库路径。

**验证安装**：

```bash
ls -la ~/.claude/skills/instruction-amplifier
ls ~/.claude/skills/instruction-amplifier/SKILL.md
```

安装后重启 Claude Code，Skill 应自动出现在可用 Skill 列表中。

### 方式 2：复制目录

如果不支持软链接，可以直接复制。

```bash
mkdir -p ~/.claude/skills
cp -r /path/to/instruction-amplifier/skill ~/.claude/skills/instruction-amplifier
```

缺点：仓库更新后需要手动重新复制。

### 方式 3：作为项目 Skill

在项目根目录创建 `.claude/skills/` 目录，然后放入 SKILL.md：

```bash
mkdir -p .claude/skills/instruction-amplifier
cp skill/SKILL.md .claude/skills/instruction-amplifier/
cp -r skill/references .claude/skills/instruction-amplifier/
```

这样该 Skill 只在该项目中可用。

## 使用方式

安装后，Claude Code 会在以下情况自动触发 instruction-amplifier：

- 用户给出很短、模糊的指令（1-3 句话）
- 用户明确说"帮我放大"或"帮我写个任务 brief"
- 用户表达的意图缺少任务执行所需的结构

你也可以主动调用：

```text
使用 instruction-amplifier skill，把这个需求放大成任务委托书：
"我想做一个命令行工具来批量处理图片"
```

## Skill 结构

```
~/.claude/skills/instruction-amplifier/
  SKILL.md                    # 核心 Skill 指令（含触发条件和输出规则）
  references/
    quick-amplify.md          # 轻度放大模板
    standard-amplify.md       # 标准任务委托书模板
    deep-amplify.md           # 深度放大模板（复杂多阶段任务）
    claude-code-brief.md      # Claude Code 开发任务适配
    product-brief.md          # 产品/项目规划适配
    document-brief.md         # 文档/PPT/报告适配
```

## 输出格式

Skill 默认输出 **Universal Task Brief**（通用任务委托书），包含：

| 字段 | 说明 |
|---|---|
| Goal | 最终要达成什么结果 |
| Background | 为什么要做、已有上下文 |
| Task Scope | 涵盖范围 + 边界 |
| Non-goals | 明确不做的事 |
| Assumptions | 合理假设（显式标注） |
| Open Questions | 需要用户确认的问题（可选） |
| Suggested Approach | 建议执行路径 |
| Deliverables | 交付物及其形态 |
| Acceptance Criteria | 可验证的验收标准 |
| Risk / Permission Notes | 风险与权限提示 |
| Final Response Format | 任务完成后如何汇报 |

输出是 **agent-agnostic** 的——可以被 Claude Code、Codex、Cursor、ChatGPT 等任何 Agent 工具使用。

## 卸载

```bash
rm ~/.claude/skills/instruction-amplifier   # 删除软链接
# 或
rm -rf ~/.claude/skills/instruction-amplifier   # 删除复制的目录
```

## 常见问题

**Q: 安装后 Claude Code 没有识别到 Skill？**
A: 重启 Claude Code 会话。确认 `~/.claude/skills/instruction-amplifier/SKILL.md` 文件存在且包含有效的 YAML frontmatter。

**Q: Skill 只适用于 Claude Code 吗？**
A: 不。Skill 的 SKILL.md 使用 Claude Code 的 frontmatter 格式来触发，但生成的 Universal Task Brief 是 agent-agnostic 的，可以直接粘贴给任何 Agent 工具使用。

**Q: 输出太长了，能简化吗？**
A: 可以。Skill 支持三种输出级别：light（核心字段）、standard（默认）、full（完整 11 字段）。对简单任务，Skill 会自动精简输出。
