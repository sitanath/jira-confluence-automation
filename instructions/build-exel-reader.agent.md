# Excel Reader Agent Instructions

## Input Format
- Source: `.xlsx` files in `data/inbox/`
- Expected sheets: Demand data, Bench data
- Required columns mapped to Demand/Bench models

## Processing Steps
- Parse `.xlsx` using openpyxl or pandas
- Validate file structure and required columns exist
- Map source columns to Demand model fields (e.g., role, location, start date, skills)
- Map source columns to Bench model fields (e.g., employee ID, availability, skills)
- Normalize skill names using the skills dictionary (`data/skills-dictionary.json`)
- Handle missing/invalid values: log warning, skip row if critical field absent

## Output Format
- Structured JSON or Python objects conforming to Demand/Bench schemas
- Summary report: rows processed, rows skipped, normalization mismatches

## Constraints
- Reject files exceeding 10 MB or 50,000 rows
- Case-insensitive skill matching; unmatched skills flagged for review
- No external API calls; all processing local
