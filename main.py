"""Demonstrates the multiply function from the calculator module."""

from calculator import multiply


def main():
    print("Demonstrating multiply():")
    print("3 * 7 =", multiply(3, 7))
    print("-4 * 5 =", multiply(-4, 5))
    print("2.5 * 4 =", multiply(2.5, 4))
    print("0 * 100 =", multiply(0, 100))


if __name__ == "__main__":
    main()
