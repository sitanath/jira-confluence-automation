# Instructions Catalog

Each entry below is an instruction file with a one-line description. Optional sub-fields after `+`:
- **Keywords** — trigger words/phrases: if user's request matches, load this instruction.
- **Target** — file glob pattern: if current file or context matches, consider this instruction relevant.
- **Exceptions** — edge cases or clarifications that don't fit in the one-liner.

---

- [`./instructions/create-status-report.agent.md`](./create-status-report.agent.md) — generate a weekly status report (accomplishments, blockers, next week) in bullet-only Markdown, max 20 lines.
  + Keywords: status report, weekly report, weekly status, accomplishments, blockers
- [`./instructions/write-meeting-notes.agent.md`](./write-meeting-notes.agent.md) — generate a meeting summary with action items and owners in bullet-only Markdown, max 20 lines.
  + Keywords: meeting notes, meeting summary, minutes, action items, owners
- [`./instructions/generate-jira-query.agent.md`](./generate-jira-query.agent.md) — generate JQL queries for common reporting scenarios (open issues, overdue, sprint scope, bugs by priority).
  + Keywords: jira, jql, jira query, sprint report, issue filter
- [`./instructions/creating-instructions.agent.md`](./creating-instructions.agent.md) — create or update instruction files, prompt wrappers, and the instruction infrastructure itself.
  + Keywords: create instruction, new instruction, update instruction, prompt file, wrapper, skill
- [`./instructions/build-exel-reader.agent.md`](./build-exel-reader.agent.md) — parse `.xlsx` from `data/inbox/`, map columns to Demand/Bench models, normalize skills via dictionary.
  + Keywords: excel reader, xlsx parser, demand model, bench model, skills normalization
- [`./instructions/demand-supply-gap.agent.md`](./demand-supply-gap.agent.md) — build "Demand vs. Supply gap by skill" view: bar chart + gap column with shortage/surplus coloring.
  + Keywords: demand supply gap, skill gap, shortage, surplus, bar chart, gap analysis
- [`./instructions/sprint-velocity-trend.agent.md`](./sprint-velocity-trend.agent.md) — describes when and how to use `tools/sprint-velocity.py` for 4-sprint velocity trend analysis.
  + Keywords: sprint velocity, velocity trend, story points, sprint planning, capacity forecast
