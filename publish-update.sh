#!/usr/bin/env bash
set -e

if ! command -v git >/dev/null 2>&1; then
  echo "Git is not installed or not in PATH."
  exit 1
fi

MSG=${*:-"Update budget planner"}

git add .
git commit -m "$MSG" || true
git push origin main

echo
echo "Update pushed successfully."
echo "GitHub Pages will auto-deploy in about 1-2 minutes."
echo "Live URL: https://aqildnish.github.io/budget-2026-couple-planner/"