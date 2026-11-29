"""Starts AURORA without a console window (used by "Start with Windows").
Anything AURORA would print goes to  %USERPROFILE%\\.aurora\\aurora.log  instead."""
import sys
from pathlib import Path

root = Path(__file__).resolve().parent
sys.path.insert(0, str(root))
home = Path.home() / ".aurora"
home.mkdir(parents=True, exist_ok=True)
log = open(home / "aurora.log", "a", encoding="utf-8", buffering=1)
sys.stdout = sys.stderr = log

from aurora.windows.app import main  # noqa: E402

main()
