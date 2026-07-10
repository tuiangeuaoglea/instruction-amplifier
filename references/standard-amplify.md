# Standard Amplify — 标准放大参考

## 适用场景

- 常规开发任务
- 中等复杂度
- 涉及多个步骤或组件
- 需要明确边界和验收标准

## 强度特征

这是默认输出强度。必须足够具体，接近 ChatGPT 给 Claude Code 写任务 brief 的细节密度。

- 必须包含：角色定位、具体对象、执行步骤、交付物、验收标准、风险边界
- 如果用户给了文件名、路径、变量名，必须保留并围绕它展开
- 有机融入自然段落和列表，不机械拆成标题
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
- 指令正文具备足够信息密度
- 不加"需要确认"（除非真正关键）
- 末尾常驻 Review Gate

## 示例

输入："帮我给用户表加一个 last_login 字段，更新登录逻辑"

正确的 v0.3 输出：

```
请作为后端开发工程师，帮我在用户表中新增 last_login 字段并更新登录逻辑。

具体步骤：
1. 先确认当前项目使用的 ORM（Django ORM / SQLAlchemy / Prisma / 其他）和 migration 工具，以及 User 模型或用户表所在文件路径。
2. 创建 migration 添加 last_login 字段：datetime 类型，允许为 NULL（兼容已有用户），默认值不需要设置。
3. 定位登录成功的代码路径——找到认证成功后返回 token 或 session 的位置，在认证成功之后、返回响应之前，更新 user.last_login 为当前 UTC 时间。
4. 确认该更新操作不会在登录失败、token 刷新、或 remember-me 自动登录等非显式登录场景中误触发。

边界：
- 只改登录成功的代码路径，不要动注册、密码重置、token 刷新、登出等流程。
- 不要修改 User 模型的其他字段或索引。
- 如果项目使用 JWT 无状态认证，确认 last_login 更新是否仍然合适（因为每次 token 验证不会触发登录逻辑）。

输出：
- 修改涉及的文件列表和每个文件的具体改动说明。
- 确认 migration 可以正常生成和执行。
- 如果发现登录代码路径存在多个入口（Web 登录 / API 登录 / OAuth 回调），逐一说明处理方式。

下一步：你可以直接使用这版；也可以回复"修改：..."补充限制、偏好或语气，我会融合后重写；回复"放弃"则停止。
```

错误的 v0.3 输出（太泛）：
> 请帮我在用户表里新增 last_login 字段并更新登录逻辑。先确认当前项目使用的 ORM 和 migration 方式，然后创建 migration 并更新登录代码。只改登录相关的代码路径。完成后确认 migration 可以正常执行。

## 使用建议

- 大多数任务适用此强度
- 默认使用 standard detail，不是 compact detail
- 如果用户说"简单点"，才明显压缩
- 指令放大后，仍然是指令，但是高信息密度的指令
