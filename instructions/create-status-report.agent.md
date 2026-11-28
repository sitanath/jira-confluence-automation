# Create Weekly Status Report

Generate a weekly status report following these rules exactly.

## Format

- Output format: **Markdown**
- Use **bullet points only** — no paragraphs or prose blocks
- Maximum **20 lines** total (including headings)
- Professional tone throughout
- No fluff words (e.g., "very", "really", "just", "basically", "awesome", "exciting")

## Required Sections

1. **Accomplishments** — work completed this week
2. **Blockers** — issues preventing progress, with owner/ask where known
3. **Next Week** — planned work for the coming week

## Rules

- Every bullet must be specific and verifiable; include ticket/task references where available
- One item per bullet; no nested bullets deeper than one level
- If a section has no items, write a single bullet: `- None`
- Do not add sections beyond the three required ones
- Do not include greetings, sign-offs, or commentary outside the sections

## Output Template

```markdown
# Weekly Status Report — <week ending date>

## Accomplishments
- <item>

## Blockers
- <item>

## Next Week
- <item>
```
