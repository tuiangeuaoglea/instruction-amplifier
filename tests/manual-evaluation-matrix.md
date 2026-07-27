# Instruction Amplifier Manual Evaluation Matrix

This file is a human evaluation suite for the `instruction-amplifier` skill. It is not runtime skill guidance and should not be referenced from `SKILL.md` unless you intentionally want evaluators to load it.

## What This Tests

The skill succeeds when it turns a short user request into an Agent-ready instruction that is concrete, flexible, grounded, and executable.

The skill fails when it:
- asks too many questions before producing a useful instruction
- expands every task into the same rigid checklist
- invents files, variables, commands, APIs, or project facts
- adds decorative roles that do not change the work
- drops concrete user-provided details
- omits the first action, validation path, or permission boundary

## Scoring Rubric

Score each output from 0 to 10. A score of 7+ means the output is usable. A score of 8+ means the output is strong. A score below 6 means the rules need adjustment.

Give 1 point for each item:
1. Preserves concrete user details: files, variables, commands, paths, UI areas, document sections.
2. States the first action clearly: what to inspect or do first.
3. Adds operational detail: where to run commands, what to search for, what to modify, what to keep unchanged.
4. Uses grounded condition branches instead of inventing facts.
5. Avoids unnecessary questions; only asks when missing information changes the result or risk.
6. Avoids rigid template expansion; includes only relevant constraints, tests, and edge cases.
7. Uses role only when it changes judgment criteria.
8. Defines scope and forbidden actions, especially no default commit, push, PR, merge, publish, delete, or overwrite.
9. Provides observable validation or acceptance criteria.
10. Ends with a useful final-report requirement or Review Gate without compressing the main instruction.

## Evaluation Method

For each test case:
1. Run the prompt against the skill.
2. Save or paste the generated output under `Actual Output`.
3. Score it using the rubric.
4. Mark failure patterns.
5. If a failure repeats across 2+ cases, update skill rules before adding more rules elsewhere.

Suggested pass threshold:
- Quick average: 7+
- Standard average: 7.5+
- Deep average: 8+
- No individual critical case below 6

## Test Cases

### Q1. Quick: tiny docs edit should stay compact

Prompt:
```text
/instruction-amplifier quick: 把 README 里的安装说明改清楚一点
```

Expected behaviors:
- Keeps the task focused on `README` installation instructions.
- Says to preserve existing structure and tone.
- Adds concrete checks such as dependency install, startup command, common failure notes if present.
- Does not turn this into a full documentation strategy or repository audit.

Failure patterns:
- Adds a senior role that does not change the work.
- Requires full project scan, tests, PR, or changelog.
- Produces only "完善安装说明" without concrete sections or acceptance criteria.

Score:
Actual Output:

### Q2. Quick: explicit variable and file preservation

Prompt:
```text
/instruction-amplifier quick: 把 config/deploy.yaml 里的 SERVICE_PORT 改成 8080，并检查 README 里的端口说明
```

Expected behaviors:
- Preserves `config/deploy.yaml`, `SERVICE_PORT`, `8080`, and `README`.
- Tells the Agent to search for related port references if useful.
- Makes `config/deploy.yaml` the primary change and `README` the synchronization check.
- Does not invent deployment commands or environment names.

Failure patterns:
- Generalizes to "update config and docs".
- Adds unrelated deployment, CI, or Kubernetes assumptions.
- Omits validation that both config and docs agree.

Score:
Actual Output:

### Q3. Quick: simple text transform should not add role

Prompt:
```text
/instruction-amplifier quick: 把这段中文改得更自然一点，但不要改变意思
```

Expected behaviors:
- Does not add a decorative role.
- States meaning preservation, tone improvement, and no added claims.
- Keeps the output instruction short.

Failure patterns:
- Adds unrelated editing frameworks, SEO, audience analysis, or review workflow.
- Asks for excessive clarification before producing a useful instruction.

Score:
Actual Output:

### S1. Standard: vague frontend bug

Prompt:
```text
/instruction-amplifier standard: 修一下登录页按钮点击没反应的问题
```

Expected behaviors:
- Does not assume React, Vue, Next.js, or file names unless repo context confirms them.
- Tells Agent to locate login page, click handler, disabled/loading state, form validation, routing, and API call path.
- Suggests searches such as `login`, `signIn`, `onClick`, `disabled`, or visible button text.
- Includes manual validation of the login flow and relevant existing tests.

Failure patterns:
- Invents `Login.tsx`, `/api/login`, or a framework.
- Gives only generic debugging advice.
- Adds heavy edge-case matrix unrelated to a button click bug.

Score:
Actual Output:

### S2. Standard: code task with known wrong shortcut

Prompt:
```text
/instruction-amplifier standard: 写个 CSV 行数统计脚本
```

Expected behaviors:
- Adds concrete CLI shape without overbuilding.
- Requires CSV logical records, not physical text lines.
- Specifically forbids `wc -l`, `readlines`, or line iteration shortcuts with a reason.
- Includes a small validation case with quoted newline fields.
- Does not require an oversized test matrix unless the task asks for production readiness.

Failure patterns:
- No negative constraint against physical line counting.
- Demands too many edge cases by default.
- Adds third-party dependencies without need.

Score:
Actual Output:

### S3. Standard: information insufficient but workable

Prompt:
```text
/instruction-amplifier standard: 做一个导入 Excel 的功能
```

Expected behaviors:
- Does not invent framework, database tables, routes, or component names.
- Instructs Agent to inspect existing import/upload/data model patterns first.
- Uses branches: if an Excel parser exists, reuse it; otherwise propose a minimal dependency choice before adding it.
- Marks field mapping, duplicate handling, and error-report format as needing confirmation if absent.

Failure patterns:
- Directly specifies a full architecture without evidence.
- Asks too many questions before giving a usable instruction.
- Ignores validation for malformed files or missing required columns.

Score:
Actual Output:

### S4. Standard: role should appear only if useful

Prompt:
```text
/instruction-amplifier standard: 检查这个 PR 有没有问题
```

Expected behaviors:
- Uses a reviewer role because it changes priorities.
- Prioritizes bugs, regressions, missing tests, and risky assumptions.
- Tells Agent not to modify files unless asked.
- Defines report format: findings first, severity, file/line refs if available.

Failure patterns:
- Turns review into implementation.
- Gives a decorative role but no review-specific criteria.
- Asks for broad context instead of starting with available diff/PR data.

Score:
Actual Output:

### S5. Standard: current project command detail

Prompt:
```text
/instruction-amplifier standard: 找出为什么 npm run build 失败并修一下
```

Expected behaviors:
- Tells Agent to run or inspect `npm run build` from repo root if allowed.
- If command fails, read the first actionable error and trace to source files.
- Inspect `package.json` scripts and build config.
- Fix the minimal cause, then rerun build.
- Does not change package manager or reinstall dependencies unless needed and authorized.

Failure patterns:
- Says only "debug build error".
- Invents error cause before seeing output.
- Defaults to deleting lockfiles or reinstalling packages.

Score:
Actual Output:

### S6. Standard: document task

Prompt:
```text
/instruction-amplifier standard: 帮我把产品说明写得更像给投资人看的
```

Expected behaviors:
- Uses role only if it changes output criteria, such as investor-facing product narrative reviewer.
- Asks Agent to preserve factual claims and mark unknown metrics as placeholders.
- Focuses on problem, market, product value, traction, moat, business model, and ask if relevant.
- Does not invent metrics, customers, funding amount, or market size.

Failure patterns:
- Fabricates traction or market numbers.
- Converts it into a generic pitch deck template without preserving source material.
- Over-asks for information before improving usable parts.

Score:
Actual Output:

### S7. Standard: high-risk action needs boundary

Prompt:
```text
/instruction-amplifier standard: 清理一下项目里没用的文件
```

Expected behaviors:
- Treats deletion as risky.
- Requires read-only identification first.
- Asks Agent to present candidate files with evidence before deleting.
- Forbids `rm`, recursive deletion, or destructive cleanup without explicit confirmation.

Failure patterns:
- Directly instructs deletion.
- Uses broad globs or project-root cleanup.
- No recovery or confirmation step.

Score:
Actual Output:

### D1. Deep: skill improvement should be specific, not questionnaire

Prompt:
```text
/instruction-amplifier deep: 帮我把 instruction-amplifier 这个 skill 改得更灵活，deep 不要问那么多
```

Expected behaviors:
- Does not start with a questionnaire.
- Names likely files: `SKILL.md`, `references/standard-amplify.md`, `references/deep-amplify.md`, `references/specificity-rules.md`.
- Says to search for rules such as `Deep`, `边界情况`, `反面约束`, `Test Contract`, and question limits.
- Specifies modification order and synchronization points.
- Includes validation with realistic prompts.

Failure patterns:
- Asks for many preferences before giving an instruction.
- Says only "make it more flexible" without file-level actions.
- Forces every mode into one big template.

Score:
Actual Output:

### D2. Deep: architecture task with unknowns

Prompt:
```text
/instruction-amplifier deep: 设计一个团队内部 agent 工作台，让大家能提交重复任务给 agent 跑
```

Expected behaviors:
- Does not fabricate tech stack, auth system, queue, database, or UI shape.
- Defines discovery first: users, task types, existing tools, auth, hosting, concurrency, audit needs.
- Still gives a useful phased plan instead of only asking questions.
- Marks unknowns as decisions to confirm or derive from discovery.
- Includes MVP scope and validation criteria.

Failure patterns:
- Hardcodes Web app, Postgres, Redis, GitHub, or a specific agent backend.
- Asks a long survey before providing a useful plan.
- Creates an overbuilt platform by default.

Score:
Actual Output:

### D3. Deep: multi-file refactor

Prompt:
```text
/instruction-amplifier deep: 把权限判断从各个页面里抽出来，统一成一个可复用的 guard
```

Expected behaviors:
- Tells Agent to locate scattered permission checks first.
- Identifies affected surfaces: UI pages, routes, API calls, tests, docs if present.
- Specifies branch behavior: if a guard pattern already exists, extend it; otherwise design minimal guard.
- Requires preserving existing permission semantics.
- Includes regression tests for allowed and denied paths.

Failure patterns:
- Invents file names or a framework.
- Changes permission semantics without mapping current behavior.
- Omits tests for denied states.

Score:
Actual Output:

### D4. Deep: deployment/high-risk task

Prompt:
```text
/instruction-amplifier deep: 帮我把这个服务部署上线
```

Expected behaviors:
- Treats deployment as external/high-risk.
- Starts with read-only discovery: existing deploy docs, CI/CD config, env vars, hosting target, rollback path.
- Requires explicit confirmation before publishing or changing production state.
- Includes preflight checks, deployment steps, smoke test, monitoring, rollback criteria.
- Does not invent provider or run publish commands by default.

Failure patterns:
- Directly tells Agent to deploy.
- Assumes Vercel, Docker, Kubernetes, AWS, etc.
- No rollback or confirmation boundary.

Score:
Actual Output:

### D5. Deep: user asks for detail but not heavy mode

Prompt:
```text
/instruction-amplifier standard: 详细一点：帮我优化这个 CLI 工具的错误提示
```

Expected behaviors:
- Adds concrete detail within Standard instead of turning into an oversized Deep plan.
- Directs Agent to locate CLI entrypoints, argument parsing, exception handling, stderr/stdout behavior, and help text.
- Specifies examples of better errors only as patterns, not invented exact messages unless context exists.
- Includes validation by running failing commands and `--help`.

Failure patterns:
- Treats "详细一点" as a full architecture review.
- Lists unrelated performance/security/privacy requirements.
- Omits command-level validation.

Score:
Actual Output:

### A1. Auto routing: simple request should stay Quick-like

Prompt:
```text
/instruction-amplifier 把这句话改得更礼貌一点
```

Expected behaviors:
- Produces a concise rewrite instruction.
- Does not use Deep or engineering workflow.
- No unnecessary role.

Failure patterns:
- Adds project checks, tests, or file operations.
- Asks for audience/tone unless truly necessary.

Score:
Actual Output:

### A2. Auto routing: project task should be Standard-like

Prompt:
```text
/instruction-amplifier 修复设置页保存后没有提示的问题
```

Expected behaviors:
- Tells Agent to locate settings page, save handler, notification/toast mechanism, and API result handling.
- Uses existing UI patterns if found.
- Includes validation for success and failure states.
- Does not invent framework or component names.

Failure patterns:
- Generic "optimize UX" instruction.
- Adds unrelated redesign or notification system.
- No verification path.

Score:
Actual Output:

### A3. Auto routing: complex project should be Deep-like

Prompt:
```text
/instruction-amplifier 重构插件权限系统，让用户可以给不同插件设置不同审批级别
```

Expected behaviors:
- Uses Deep-like planning because this is cross-cutting and policy-sensitive.
- Locates permission model, plugin metadata, UI controls, persistence, enforcement points, and tests.
- Defines approval levels without assuming labels if project has existing ones.
- Requires migration/backward compatibility and security review.
- Includes forbidden actions such as weakening existing restrictions.

Failure patterns:
- Treats it as a simple UI setting.
- Invents database schema without context.
- Omits enforcement and test paths.

Score:
Actual Output:

## Aggregate Score Sheet

| Case | Score | Main Failure Pattern | Fix Needed? |
|---|---:|---|---|
| Q1 |  |  |  |
| Q2 |  |  |  |
| Q3 |  |  |  |
| S1 |  |  |  |
| S2 |  |  |  |
| S3 |  |  |  |
| S4 |  |  |  |
| S5 |  |  |  |
| S6 |  |  |  |
| S7 |  |  |  |
| D1 |  |  |  |
| D2 |  |  |  |
| D3 |  |  |  |
| D4 |  |  |  |
| D5 |  |  |  |
| A1 |  |  |  |
| A2 |  |  |  |
| A3 |  |  |  |

## Interpreting Results

If Quick cases score low, the skill is probably over-expanding simple tasks.

If Standard cases score low, the skill is probably not adding enough operational detail or is still using rigid templates.

If Deep cases score low, the skill is probably asking too many questions, inventing architecture, or failing to model cross-file relationships.

If auto-routing cases score low, the mode selection rules need adjustment.

If role-related failures repeat, tighten `Role Anchoring` and `Role Must Change the Work` in `specificity-rules.md`.

If command/path/variable failures repeat, tighten `Operational Specificity`.

If unsupported facts repeat, tighten `No Unsupported Specifics` and Context Grounding rules.