# Standard Amplify — 标准放大参考

## 适用场景

- 常规开发任务
- 中等复杂度
- 涉及多个步骤或组件
- 需要明确边界和验收标准

## 强度特征

- 指令正文中等长度（5-15 句）
- 有机包含：目标、背景、范围、非目标、关键步骤、交付物、验收标准
- 不机械拆成标题
- 如有真正关键的确认问题，加入"需要确认"
- 末尾常驻 Review Gate

## 内部骨架

Standard 内部仍用 v0.2 的 11 字段作为自检清单：

- Goal / Background / Task Scope / Non-goals / Assumptions / Open Questions / Suggested Approach / Deliverables / Acceptance Criteria / Risk Notes / Final Response Format

但最终输出不要机械展示这些字段。将相关内容有机融入指令正文。

## 输出形态

遵循 v0.3 Canonical Amplified Instruction 协议：

- 第一行直接是指令正文
- 不加标题、前缀、引导语
- 不加"需要确认"（除非真正关键）
- 末尾常驻 Review Gate

## 示例

输入："帮我给用户表加一个 last_login 字段，更新登录逻辑"

正确的 v0.3 输出：

```
请帮我在用户表里新增 last_login 字段并更新登录逻辑。先确认当前项目使用的 ORM 和 migration 方式，然后：1）创建 migration 添加 last_login 字段（datetime 类型，允许为空）；2）在登录成功的代码路径里更新 last_login 为当前时间；3）确保不影响现有登录流程和测试。只改登录相关的代码路径，不要动注册、密码重置等其他流程。完成后确认 migration 可以正常执行。

下一步：你可以直接使用这版；也可以回复"修改：..."补充限制、偏好或语气，我会融合后重写；回复"放弃"则停止。
```

## 使用建议

- 大多数任务适用此强度
- 保持简洁，不要为了填结构而加入无关内容
- 指令放大后，仍然是指令
