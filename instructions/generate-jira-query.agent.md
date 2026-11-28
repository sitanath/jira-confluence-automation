# Generate Jira Query (JQL)

Generate JQL queries for common reporting scenarios following these rules exactly.

## Format

- Output format: **Markdown**
- Use **bullet points only** — no paragraphs or prose blocks
- Maximum **20 lines** total (including headings)
- Professional tone throughout
- No fluff words (e.g., "very", "really", "just", "basically", "awesome", "exciting")

## Required Output

- One bullet per scenario: `- <scenario>: ` followed by the JQL in backticks
- Each query must be valid, runnable JQL (correct field names, operators, and functions)
- Include an `ORDER BY` clause when result ordering matters for the report

## Rules

- Use placeholders in angle brackets for user-specific values (e.g., `<PROJECT>`, `<sprint>`, `<user>`)
- Prefer relative date functions (`startOfWeek()`, `-7d`, `endOfSprint()`) over hard-coded dates
- One scenario per bullet; no nested bullets deeper than one level
- Do not invent custom fields; flag them as `cf[<id>]` placeholders if required
- Do not include greetings, sign-offs, or commentary outside the bullets

## Common Scenarios to Support

- Open issues by assignee, overdue issues, issues resolved this week, current sprint scope,
  blocked issues, unassigned backlog, recently updated issues, bugs by priority

## Output Template

```markdown
# JQL Queries — <reporting scenario/context>

- <scenario>: `project = <PROJECT> AND status = "In Progress" ORDER BY priority DESC`
```
