#!/bin/bash
# This script demonstrates the Task Manager CLI with simulated user input

# Test the interactive CLI by feeding it commands

# Test scenario:
# 1. Add a task
# 2. Add another task
# 3. Show all tasks
# 4. Search for a task
# 5. Edit a task
# 6. Delete a task
# 7. Save tasks
# 8. Exit

echo "=== Task Manager CLI Demo ==="
echo ""
echo "Running: dart run bin/main.dart"
echo ""

# Send input commands to the dart CLI
# Format: option number, then answers to prompts
printf "1\ntask001\nBuy Milk\nGet fresh milk from store\n2025-11-25\n5\n3\nmilk\n8\n" | dart run bin/main.dart
