# Instruction Amplifier

把一句话需求放大为 Agent 可直接执行的工程规格书。

## 安装

```bash
# 1. 克隆到 Claude Code skills 目录
cd .claude/skills
git clone https://github.com/tuiangeuaoglea/instruction-amplifier.git

# 2. 安装快捷入口（可选，推荐）
cd instruction-amplifier
bash install.sh          # Linux / macOS
# install.bat            # Windows
```

重启 Claude Code 即可。

## 使用

```
/instruction-amplifier [quick:|standard:|deep:] <你的需求>
```

| 模式 | 适合 |
|------|------|
| `quick:` | 简单脚本、单文件修改、边界明确的小任务 |
| `standard:` | 普通工程任务、涉及多文件、需要项目上下文（默认） |
| `deep:` | 复杂架构、Skill 开发、多阶段任务、需审查闭环 |

省略模式时自动判断深度。

### 快捷入口

运行 `install.sh` 后，输入 `/instruction-amplifier` 时菜单会直接列出三个子模式，一键直达。

## 示例

```
/instruction-amplifier quick: 写一个 Python 脚本把 CSV 转 JSON
/instruction-amplifier standard: 给用户模块加邮箱验证
/instruction-amplifier deep: 设计一个插件系统支持热加载
```

## 工作原理

1. **Context Grounding** — 从对话和项目中收集真实上下文
2. **Agent Task Contract** — 构建 10 字段执行契约
3. **Canonical Amplified Instruction** — 渲染为自然语言指令

三种深度控制收集多少上下文、构建多完整的契约、输出多详细的指令。

## 许可

MIT
