# Task Manager CLI - Usage Guide

## Features

This Task Manager CLI provides 5 main functions:

1. **Add Task** - Create a new task with ID, title, description, and optional due date
2. **Edit Task** - Update an existing task (title, description, completion status)
3. **Search Task by Title** - Find tasks by keyword (case-insensitive)
4. **Delete Task** - Remove a task by ID
5. **Save/Load Tasks** - Persist tasks to `tasks.json` and reload them

## Running the Application

From the `task_manager` directory:

```bash
dart run bin/main.dart
```

## Interactive Menu

The CLI presents a menu with 8 options:

```
1. Add Task           - Create a new task
2. Edit Task          - Modify an existing task
3. Search Task        - Find tasks by title
4. Delete Task        - Remove a task
5. Show All Tasks     - Display all tasks
6. Save Tasks         - Save to tasks.json
7. Load Tasks         - Load from tasks.json
8. Exit               - Quit the program
```

## Example Workflow

1. **Add a task:**
   - Choose option `1`
   - Enter ID: `task1`
   - Enter Title: `Buy Groceries`
   - Enter Description: `Milk, Bread, Eggs`
   - Enter Due Date (optional): `2025-11-30`

2. **Search for tasks:**
   - Choose option `3`
   - Enter keyword: `Groceries`
   - View matching results

3. **Edit a task:**
   - Choose option `2`
   - Enter Task ID: `task1`
   - Update any field (or press Enter to skip)

4. **Delete a task:**
   - Choose option `4`
   - Enter Task ID: `task1`

5. **Save tasks:**
   - Choose option `6`
   - Tasks are saved to `tasks.json`

6. **Load tasks:**
   - Choose option `7`
   - Previously saved tasks are loaded

## Data Format (tasks.json)

Tasks are stored as JSON:

```json
[
  {
    "id": "task1",
    "title": "Buy Groceries",
    "description": "Milk, Bread, Eggs",
    "dueDate": "2025-11-30T00:00:00.000Z",
    "isCompleted": false
  }
]
```

## Features Summary

✅ Add Task (with optional due date)
✅ Edit Task (title, description, completion status)
✅ Search Task by title (case-insensitive substring match)
✅ Delete Task by ID
✅ Save Tasks to JSON
✅ Load Tasks from JSON
✅ Interactive menu-driven UI
✅ Input validation
✅ Emoji-enhanced user feedback
