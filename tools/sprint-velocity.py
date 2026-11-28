#!/usr/bin/env python3
"""Calculate sprint velocity and display a 4-sprint velocity trend."""

import argparse
import sys


def parse_args():
    parser = argparse.ArgumentParser(
        description="Calculate sprint velocity trend for last 4 sprints."
    )
    parser.add_argument(
        "velocities",
        nargs=4,
        type=float,
        metavar=("CURRENT", "SPRINT_1", "SPRINT_2", "SPRINT_3"),
        help="Story points: current sprint, then last 3 sprints (most recent first)",
    )
    return parser.parse_args()


def calculate_average(velocities):
    return sum(velocities) / len(velocities)


def display_trend(velocities):
    labels = ["Sprint -3", "Sprint -2", "Sprint -1", "Current"]
    ordered = list(reversed(velocities[1:])) + [velocities[0]]
    max_velocity = max(ordered)
    bar_width = 40

    print("\n" + "=" * 60)
    print("SPRINT VELOCITY TREND (Last 4 Sprints)")
    print("=" * 60)

    for label, velocity in zip(labels, ordered):
        bar_length = int((velocity / max_velocity) * bar_width) if max_velocity > 0 else 0
        bar = "#" * bar_length
        print(f"{label:>10} | {bar:<{bar_width}} {velocity:.1f} pts")

    print("-" * 60)
    avg = calculate_average(ordered)
    print(f"{'Average':>10} | {avg:.1f} pts")
    print(f"{'Current':>10} | {velocities[0]:.1f} pts")

    diff = velocities[0] - avg
    trend = "UP" if diff > 0 else "DOWN" if diff < 0 else "FLAT"
    print(f"{'Trend':>10} | {trend} {abs(diff):.1f} pts {'above' if diff > 0 else 'below' if diff < 0 else 'at'} average")
    print("=" * 60 + "\n")


def main():
    args = parse_args()
    velocities = args.velocities

    if any(v < 0 for v in velocities):
        print("Error: Velocity values must be non-negative.", file=sys.stderr)
        sys.exit(1)

    display_trend(velocities)


if __name__ == "__main__":
    main()
