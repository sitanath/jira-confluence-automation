# Write Meeting Notes

Generate a meeting summary following these rules exactly.

## Format

- Output format: **Markdown**
- Use **bullet points only** — no paragraphs or prose blocks
- Maximum **20 lines** total (including headings)
- Professional tone throughout
- No fluff words (e.g., "very", "really", "just", "basically", "awesome", "exciting")

## Required Sections

1. **Summary** — key points and decisions from the meeting
2. **Action Items** — each with a named owner and due date where known

## Rules

- Every bullet must be specific and verifiable
- Each action item must follow the format: `- <action> — Owner: <name>` (append `, Due: <date>` when known)
- One item per bullet; no nested bullets deeper than one level
- If there are no action items, write a single bullet: `- None`
- Do not add sections beyond the two required ones
- Do not include greetings, sign-offs, or commentary outside the sections

## Output Template

```markdown
# Meeting Notes — <meeting title>, <date>

## Summary
- <key point or decision>

## Action Items
- <action> — Owner: <name>, Due: <date>
```
