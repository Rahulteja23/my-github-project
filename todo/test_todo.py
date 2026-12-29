import unittest

from add import add_task
from count import count_tasks
from view import view_tasks


class TaskTests(unittest.TestCase):
    def test_empty_list(self):
        self.assertEqual(count_tasks([]), 0)

    def test_one_task(self):
        tasks = []
        add_task(tasks, "Learn Git")
        self.assertEqual(view_tasks(tasks), ["Learn Git"])
        self.assertEqual(count_tasks(tasks), 1)

    def test_order_and_count(self):
        tasks = []
        for title in ["Read", "Commit", "Push"]:
            add_task(tasks, title)
        self.assertEqual(view_tasks(tasks), ["Read", "Commit", "Push"])
        self.assertEqual(count_tasks(tasks), 3)

    def test_view_returns_a_copy(self):
        tasks = ["Learn Git"]
        view_tasks(tasks).clear()
        self.assertEqual(tasks, ["Learn Git"])


if __name__ == "__main__":
    unittest.main()
