#!/bin/bash
# Double-click this file in Finder to make charts.
cd "$(dirname "$0")" || exit 1
if [ ! -x .venv/bin/python ]; then
  echo "Setup has not been done yet. Ask for help (see SETUP.md)."
  read -r -p "Press Enter to close."
  exit 1
fi
.venv/bin/python main.py
echo
echo "Charts are in the 'screenshots' folder."
open screenshots 2>/dev/null
read -r -p "Press Enter to close."
