# Pull requests

Write PR titles, descriptions, and comments in **繁體中文**.
**Git commit messages are English**, imperative, subject under 72
characters — they live in history and get searched by tooling.

This repo's `.github/PULL_REQUEST_TEMPLATE.md` is authoritative on
structure. What follows only adds what it does not say.

## Preparing

- Work on a feature branch. Never prepare a request from the default branch.
- Use a concise descriptive title with no Conventional Commit prefix,
  because one request may carry more than one kind of change.
- Link the issue in the template's Related Issue section (`Closes #<n>`). If
  there is no tracked issue, drop the section — never leave an unlinked
  `Closes #` or empty issue marker.
- **Do not open a request, draft included, without the developer asking.**
- Open a request with `gh pr create` and update it with
  `gh pr edit`.

## Description shape

1. A plain-language opening: what changed and why, as a reviewer who did
   not write it would need it.
2. A visual the forge renders inline, chosen by what changed:

   | Change | Visual |
   | --- | --- |
   | Flow or state transition | Mermaid `flowchart` / `stateDiagram` |
   | Cross-service or API interaction | Mermaid `sequenceDiagram` |
   | Data model | Mermaid `erDiagram` |
   | Appearance | Before/after screenshots |
   | Multi-step interaction | Short recording |
   | Backend or library only | None; test output instead |

   Pair before and after. At most one diagram unless it is such a pair.

   In a Mermaid label, write a path parameter as `:id`, not `{id}` — `{}`
   opens a rhombus node and fails the parse — and break lines with `<br/>`,
   not `\n`, which is not a line break inside a quoted label.

   Upload the file with the repeatable `--attach` flag —
   `gh pr create --attach './after.png#After'`.
   Alt text follows the path after `#`, and a path the body already
   references as `![alt](./after.png)` is rewritten to point at the
   uploaded asset. Only when capture is genuinely impossible, leave a
   named placeholder comment.
3. A collapsed technical trailer holding implementation notes, verification,
   and lessons learned. Skip affected paths — the forge's own diff view
   already shows those.

<!-- Keep the line below even when the visual guidance above is cut
short. It is the one rule whose absence costs someone else. -->
**No personally identifiable information in any attachment**, whatever
you end up attaching. `verification.md`'s capture rules say what that
means here.

## Risk tier

Every request states its tier in one line, set by what the change
touches, not by who wrote it, such as `Risk: Medium — changes how
retries back off`.

| Tier | The change touches |
| --- | --- |
| Low | Documentation, copy, tests only, or an addition behind a flag that ships off |
| Medium | Any other behaviour |


**Always-human paths**: `.claude-plugin/marketplace.json`, `skills/SKILL.md`
（共識門檻、VETO 與資料分級規則的唯一準則）, and `skills/magi-security/SKILL.md`. A change touching one is never Low.

**Enforced by the forge**: nothing yet — there is no `CODEOWNERS` and `main` has no branch rules.
The `check` workflow (`.github/workflows/check.yml`) runs `scripts/check.sh` on every pull request and on pushes to `main`, but it blocks a merge only once branch rules require it.
The tier names the risk; only that enforcement decides how many approvals
a merge needs.

An agent's or bot's approval never counts as a person's. On a request an
agent wrote, the person who directed the agent is its accountable author.

## Merge confidence

Add this section only when a plain `git revert` would not undo the change or
an external consumer is affected; otherwise omit it. A known risk is
mergeable when evidence and a mitigation cover it:

- **Risk**: what could go wrong and who notices — which users, consumers, or
  downstream systems — and how soon.
- **Evidence**: the tests, CI jobs, smoke output, or staging check that
  exercise the risky path. Confirm a CI job actually ran on this change; a
  job skipped by a path filter is no evidence.
- **Mitigation**: what limits the damage — a backup and restore path, a
  feature flag, a staged rollout, or written confirmation from whoever runs
  an external dependency.

With neither evidence nor mitigation, say so and keep the request a draft.

## Tests land with the behaviour

- **Product logic**: none. This repo ships Markdown skills only, with no test suite;
  `scripts/check.sh` is the gate. A skill whose observable behaviour changes says in
  the description how it was exercised.
- **Exempt**: `README*.md`, `docs/`, `scripts/` — documentation, CI configuration, scripts, and
  dependency bumps with no behaviour change.
- **Structurally untestable** code — configuration classes, all-static
  factories — is declared in the description, naming what covers it instead.

No coverage threshold. The reviewer judges whether the new behaviour is
actually exercised.

## Review readiness

Nothing unverified enters review. Two orders satisfy that:

- **Default**: verify locally per `verification.md`, then open the
  request with the evidence.
- **When only a deployed environment can verify** — see the list in
  `verification.md` — open the request as a draft
  (`gh pr create --draft`), let the pipeline
  deploy, verify against it, attach evidence citing the pipeline or
  deployment id and the commit SHA, then mark it ready.

State in the description which paths were verified and which were not,
with the reason.
