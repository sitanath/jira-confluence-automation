# Demand vs. Supply Gap Agent Instructions

## Input Format
- Demand data: list of roles with required skills and counts
- Bench/Supply data: list of available resources with skills
- Skills dictionary for normalization

## Processing Steps
- Aggregate demand count per normalized skill
- Aggregate supply (bench) count per normalized skill
- Calculate gap: `supply - demand` (positive = surplus, negative = shortage)
- Sort by gap magnitude descending

## Output Format
- Bar chart: X-axis = skill, Y-axis = count (demand bars, supply bars side-by-side)
- Gap column: numeric value with color coding (red = shortage, green = surplus)
- Table view: Skill | Demand | Supply | Gap | Status

## Constraints
- Skills not in dictionary flagged as "Unmapped"
- Zero-demand skills excluded unless supply exists
- Chart limited to top 20 skills by gap magnitude; full data in table export
- Output formats: PNG/SVG chart, CSV/JSON table
