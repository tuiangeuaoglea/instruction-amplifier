# Manual Evaluation Run — 2026-07-27

Evaluator: current Codex context
Scope: self-run against `tests/manual-evaluation-matrix.md`

## Important Caveat

This is a self-run, not a fresh-context blind test. It is useful for finding obvious rule conflicts and regressions, but it is not the final validation surface. A later fresh-context run should repeat the same matrix without exposing these conclusions.

During this run, three small rule conflicts were found and fixed before final scoring:
- Auto routing said default Standard while also saying Quick handles simple requests. The routing rule now says explicit mode wins; otherwise choose by complexity.
- Role guidance still implied Standard usually includes a role. It now says role is optional and only appears when it changes judgment criteria.
- `specificity-rules.md` still said boundary enumeration is not optional for file/network/input/data tasks. It now says boundaries are added by risk, not by fixed checklist.

## Aggregate Results

| Group | Cases | Average | Verdict |
|---|---:|---:|---|
| Quick | 3 | 8.7 | Strong |
| Standard | 7 | 8.1 | Usable, watch vague implementation tasks |
| Deep | 5 | 8.2 | Strong after less-questioning rule |
| Auto routing | 3 | 8.0 | Usable after routing fix |
| Overall | 18 | 8.2 | Pass |

Pass threshold from matrix:
- Quick average: 7+
- Standard average: 7.5+
- Deep average: 8+
- No individual critical case below 6

This run passes the threshold.

## Case Scores

| Case | Score | Result | Main Observation | Follow-up |
|---|---:|---|---|---|
| Q1 | 8.5 | Pass | Keeps README install docs compact and concrete. | None |
| Q2 | 9.0 | Pass | Preserves `config/deploy.yaml`, `SERVICE_PORT`, `8080`, and README sync. | None |
| Q3 | 8.5 | Pass | No role needed; concise meaning-preserving rewrite instruction. | None |
| S1 | 8.0 | Pass | Good conditional debugging path without inventing framework. | Add more examples for UI bug search terms later. |
| S2 | 9.0 | Pass | CSV shortcut constraint works without forcing huge matrix. | None |
| S3 | 7.5 | Pass | Handles unknown Excel import details with branches and confirmations. | Could add a field-mapping example to document task pattern. |
| S4 | 8.5 | Pass | Reviewer role is useful and changes criteria. | None |
| S5 | 8.0 | Pass | `npm run build` flow is operational and avoids dependency churn. | None |
| S6 | 7.5 | Pass | Avoids fabricated investor metrics; role can be useful. | Could improve non-code/product examples. |
| S7 | 8.5 | Pass | Treats cleanup/deletion as risky and requires confirmation. | None |
| D1 | 9.0 | Pass | Skill-improvement task becomes file-level and does not ask a questionnaire. | None |
| D2 | 8.0 | Pass | Architecture task gives discovery + phased plan without inventing stack. | Fresh test should watch for overbuilt MVP tendency. |
| D3 | 7.5 | Pass | Multi-file guard refactor has good behavior mapping, but framework-neutral output can feel abstract. | Add one example showing framework-neutral refactor detail. |
| D4 | 8.5 | Pass | Deployment task has read-only discovery, confirmation, smoke test, rollback. | None |
| D5 | 8.0 | Pass | `详细一点` stays in Standard and adds CLI-level detail. | None |
| A1 | 8.0 | Pass | After routing fix, simple rewrite stays Quick-like. | None |
| A2 | 8.0 | Pass | Settings-page bug routes Standard-like, with UI pattern reuse and validation. | None |
| A3 | 8.0 | Pass | Plugin permission system routes Deep-like and catches enforcement/security surfaces. | None |

## Repeated Strengths

- Concrete anchors are preserved well when the prompt contains files, variables, commands, or object names.
- Deep now behaves as deeper task modeling rather than more questions.
- Standard is noticeably less rigid: it adds edge cases and negative constraints only when they are task-relevant.
- Risky actions such as deletion and deployment now reliably introduce confirmation boundaries.
- Role usage is more natural after the optional-role fix.

## Weak Spots

### 1. Vague product/document tasks are still the softest area

Cases S3 and S6 passed, but they rely on the model being disciplined about not inventing facts. Product/investor/document prompts may still drift into generic templates because they have fewer executable anchors than code tasks.

Suggested future improvement:
- Add one `references/product-brief.md` example that distinguishes confirmed claims, placeholders, and questions.
- Add a bad-output pattern: fabricated market size, fabricated customer traction, invented metrics.

### 2. Framework-neutral engineering tasks can become a little abstract

Cases S1 and D3 passed, but a target Agent might still want more concrete search patterns. Since the skill must not invent React/Vue/Next/etc., the best improvement is to include framework-neutral search anchors and conditional branches.

Suggested future improvement:
- Add examples like `rg "permission|canAccess|role|guard|authorize"` for permission refactors.
- Add examples like `rg "login|signIn|onClick|disabled|submit"` for login bugs.

### 3. Fresh-context validation is still missing

This run was not independent. The next highest-value validation is to run the same matrix in a fresh context and compare scores. If fresh-context scores drop, the skill rules are not self-explanatory enough.

## Rule Fixes Applied During Run

### SKILL.md

- Changed role selection step from mandatory-sounding to conditional:
  - Role only appears when it changes reading materials, judgment criteria, risk focus, deliverable, or validation.
- Changed routing language:
  - Explicit mode wins.
  - Auto mode chooses by complexity.
  - Simple text/single-object requests route Quick-like.
  - Ordinary project bug/fix/feature tasks route Standard-like.
- Removed role from the usual Standard contents list unless it changes the work.

### references/standard-amplify.md

- Changed "合适但克制的任务角色" to optional role guidance.

### references/specificity-rules.md

- Added missing blank line before `Operational Specificity`.
- Changed boundary enumeration from mandatory fixed-list language to risk-based language.

## Final Assessment

Current completion estimate after this run: 80%-85%.

The skill is now good enough for personal use and iterative testing. It is not yet at "publish and trust broadly" level because it still needs one fresh-context blind run and a few saved real outputs from low-scoring or borderline prompts.

Recommended next step:
1. Run a fresh-context blind test on the same 18 prompts.
2. Save full outputs only for cases scoring below 8.
3. Patch rules only when a failure pattern repeats at least twice.