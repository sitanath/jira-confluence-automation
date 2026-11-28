# Sprint Velocity Trend Agent Instructions

## When to Use
- End of sprint to analyze team velocity
- Sprint planning to forecast capacity based on historical data
- Retrospectives to visualize performance trends
- Stakeholder reporting on delivery predictability

## Tool Location
`tools/sprint-velocity.py`

## Command Syntax
```sh
python tools/sprint-velocity.py <current> <sprint-1> <sprint-2> <sprint-3>
```

## Arguments
| Position | Description |
|----------|-------------|
| 1 | Story points completed in current sprint |
| 2 | Velocity from last sprint (most recent) |
| 3 | Velocity from 2 sprints ago |
| 4 | Velocity from 3 sprints ago |

## Example
```sh
python tools/sprint-velocity.py 42 38 35 40
```

## Output
- Bar chart showing 4-sprint velocity trend (oldest to current)
- Average velocity across all 4 sprints
- Trend indicator: UP/DOWN/FLAT relative to average

## Constraints
- All values must be non-negative numbers
- Exactly 4 arguments required
- Floats accepted for partial story points
