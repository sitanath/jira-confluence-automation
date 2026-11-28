# Sprint Velocity Skill

Analyze and visualize sprint velocity trends across 4 sprints.

## Components
- **Tool:** [`tools/sprint-velocity.py`](../tools/sprint-velocity.py)
- **Instructions:** [`instructions/sprint-velocity-trend.agent.md`](../instructions/sprint-velocity-trend.agent.md)

## Capability
Calculate current sprint velocity, compare against last 3 sprints, and display a bar chart trend with average and direction indicator.

## When to Invoke
- User asks about sprint velocity or velocity trend
- End-of-sprint analysis or retrospective
- Sprint planning for capacity forecasting
- Stakeholder reporting on delivery metrics

## Keywords
`sprint velocity`, `velocity trend`, `story points`, `sprint analysis`, `capacity forecast`, `sprint planning`, `retrospective`

## Usage

### Input Required
| Argument | Description |
|----------|-------------|
| Current sprint | Story points completed this sprint |
| Sprint -1 | Velocity from last sprint |
| Sprint -2 | Velocity from 2 sprints ago |
| Sprint -3 | Velocity from 3 sprints ago |

### Command
```sh
python tools/sprint-velocity.py <current> <sprint-1> <sprint-2> <sprint-3>
```

### Example
```sh
python tools/sprint-velocity.py 50 40 45 42
```

### Output
- ASCII bar chart: 4-sprint velocity comparison
- Average velocity across all 4 sprints
- Trend indicator: UP/DOWN/FLAT relative to average

## Constraints
- All values must be non-negative
- Exactly 4 arguments required
- Accepts integers or floats
