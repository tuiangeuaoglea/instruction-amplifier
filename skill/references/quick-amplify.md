# Quick Amplify — 轻度放大

## 适用场景

- 简单、明确的任务
- 用户指令虽然短，但意图清晰
- 不需要深度上下文分析
- 单步骤或少量步骤

## 示例触发

- "帮我写个 Python 脚本读取 CSV"
- "查一下这个 API 怎么用"
- "把这个配置改成环境变量"

## 输出模板

```markdown
## Agent-Ready Task Brief：[一句话概述]

### Goal
[一句话说清要完成什么]

### Assumptions
- [2-3 个关键假设]

### Suggested Approach
1. [步骤 1]
2. [步骤 2]

### Deliverables
- [具体的交付物]

### Acceptance Criteria
- [ ] [1-2 个验收条件]
```

## 输出示例

输入："帮我写个 Python 脚本读取 CSV 文件并打印行数"

```markdown
## Agent-Ready Task Brief：CSV 行数统计脚本

### Goal
读取 CSV 文件并输出总行数（不含表头）。

### Assumptions
- CSV 使用 UTF-8 编码（假设，如有其他编码请说明）
- 第一行为表头（假设，如无表头请说明）
- 使用 Python 标准库 csv 模块

### Suggested Approach
1. 用 argparse 接收文件路径参数
2. 用 csv.reader 读取文件
3. 跳过表头，计数数据行
4. 打印行数

### Deliverables
- 一个可执行的 Python 脚本

### Acceptance Criteria
- [ ] 能正确统计 CSV 行数（不含表头）
- [ ] 文件不存在时有友好错误提示
```

## 何时不用 Quick Amplify

- 任务涉及多个子系统或组件 → 用 Standard Amplify
- 任务有复杂的前置条件和约束 → 用 Standard Amplify
- 任务需要架构决策或多阶段规划 → 用 Deep Amplify
