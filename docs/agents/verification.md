# Verification

How an agent exercises a change in this repo before it reaches review.
Human setup narrative lives in `README.md`; this file
holds only what an agent needs.

## Starting the environment

```sh
scripts/check.sh
```

<!-- drift:forge github -->
<!-- drift:entrypoint scripts/check.sh -->

It never prompts. A step needing a human aborts non-zero naming the
prerequisite — see Human prerequisites below.

**Proof it ran**: `scripts/check.sh` exits zero and prints `ok: .claude-plugin/marketplace.json and N skill paths`. This repo is Markdown skills with no build, so there is no artifact to run.

## Checks

Record what the lookup cannot give. A task runner already names and
describes its own tasks, so copy none of them here; say where they live
and which command lists them.

| What | Command |
| --- | --- |
| The gate: `.claude-plugin/marketplace.json` parses; every skill it lists has `SKILL.md` frontmatter with `name` and `description`. CI runs it as the `check` workflow on every pull request | `scripts/check.sh` |
| The marketplace manifest against Claude Code's own schema (needs the `claude` CLI; warns on the ignored `repository` field) | `claude plugin validate .` |
| Markdown links and the manual-install commands in `README.md` | read by hand against `skills/` |

**A flaky test gets its cause fixed.** A sleep, a retry until green, or a
skip only hides it. Where the cause cannot be found, delete the test and say
why in the request, so the gap is on the record rather than in the suite.

## Human prerequisites

Run once, by a person. The start command fails until they are done.

- [ ] `jq` installed (`scripts/check.sh` exits non-zero naming it when absent)
- [ ] `CODEOWNERS` lists the always-human paths, and the default branch
      requires code-owner review.
- [ ] New commits dismiss earlier approvals.
- [ ] No bot account is a required approver.
- [ ] Unresolved review threads block the merge.

## Ports

Not applicable. This repo has no listening service, so several agents
can run the gate in the same clone at once.

## Capturing evidence

- Recording and screenshots: none needed — the repo has no UI.- UI locale: **not applicable, the UI has one language**

**This document is where the capture rules live**, and the request
document points here rather than restating them. A capture taken on the
developer's own machine carries their account's data, username, and home
paths as readily as a shared environment does. Assert on the frame, a
marker, or fixture data, and crop or mask what the tool happened to be
showing.

For a change behind a mode switch or feature flag, confirm the far end
received the call. A healthy container and a green build are not
evidence that an integration is wired up.

## Not verified

- 三機平行分析流程（`/magi`、`/magi-*`）：Gemini / Codex 兩個 MCP server 需帳號與本機 CLI，且任務內容會外送第三方供應商，`scripts/check.sh` 只驗證結構、不執行；skill 的實際行為與投票結果無自動化檢查。

A gap you could have closed is not a gap. Run the check whose dependency
you have already seen running, and report a check you skipped as untried,
rather than recording it here as one this repo cannot run.

