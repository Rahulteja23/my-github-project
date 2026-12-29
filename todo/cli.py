"""Display the task titles passed on the command line and their total."""

import sys

from add import add_task
from count import count_tasks
from view import view_tasks


def main(titles):
    tasks = []
    for title in titles:
        add_task(tasks, title)
    for number, title in enumerate(view_tasks(tasks), start=1):
        print(f"{number}. {title}")
    print("Task count:", count_tasks(tasks))


if __name__ == "__main__":
    main(sys.argv[1:])
