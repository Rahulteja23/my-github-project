"""Run with python calculator.py add 20 30 or python calculator.py sub 50 20."""
import argparse

from addition import add
from subtraction import subtract


def main():
    parser = argparse.ArgumentParser(description="Add or subtract two numbers.")
    parser.add_argument("operation", choices=["add", "sub"])
    parser.add_argument("a", type=float)
    parser.add_argument("b", type=float)
    args = parser.parse_args()
    operation = add if args.operation == "add" else subtract
    print(f"Result: {operation(args.a, args.b):g}")


if __name__ == "__main__":
    main()
