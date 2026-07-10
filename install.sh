#!/usr/bin/env bash
# Instruction Amplifier — 安装快捷入口
# 用法: cd .claude/skills/instruction-amplifier && bash install.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$(dirname "$SCRIPT_DIR")"

declare -A MODES=(
  ["quick"]="Quick 深度 — 简单、单对象、轻量但可执行。适合小脚本、单文件修改、边界明确的任务。"
  ["standard"]="Standard 深度（默认）— 普通工程任务。适合涉及当前项目、多文件、需要上下文的任务。"
  ["deep"]="Deep 深度 — 复杂、多文件、架构、审查闭环。适合 Skill 开发、架构设计、专家任务委托书。"
)

for MODE in quick standard deep; do
  TARGET="$SKILLS_DIR/instruction-amplifier-$MODE"
  DESC="${MODES[$MODE]}"
  mkdir -p "$TARGET"
  cat > "$TARGET/SKILL.md" << EOF
---
name: instruction-amplifier-$MODE
description: $DESC
user-invocable: true
disable-model-invocation: true
---

你是 instruction-amplifier 的 ${MODE^} 模式快捷入口。用户已通过菜单选择了 ${MODE^} 深度。

你的唯一职责：使用 Skill 工具调用 \`instruction-amplifier\`，args 设置为字符串 \`$MODE: \` 拼接用户的完整输入。

不要自行处理用户请求。不要输出任何内容。只做路由转发。
EOF
  echo "✓ 已创建 $TARGET/SKILL.md"
done

echo ""
echo "安装完成！重启 Claude Code 后，输入 /instruction-amplifier 即可看到三个子模式。"
