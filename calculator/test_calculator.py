import unittest
from addition import add
from subtraction import subtract


class CalculatorTests(unittest.TestCase):
    def test_addition(self):
        self.assertEqual(add(20, 30), 50)

    def test_subtraction(self):
        self.assertEqual(subtract(50, 20), 30)

    def test_negative_operand(self):
        self.assertEqual(add(7, -3), 4)

    def test_zero(self):
        self.assertEqual(subtract(0, 0), 0)


if __name__ == "__main__":
    unittest.main()
