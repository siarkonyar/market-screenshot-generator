# Setup guide

This file has two parts:

- **Part A** is for whoever sets the project up (a person or an AI agent).
- **Part B** is for the person who uses it day to day and doesn't need to know any technical details.

---

## Part A: Setting it up (for helpers and agents)

### Requirements

| Item | Requirement |
| --- | --- |
| Python | **3.11 or newer**, built for the Mac's own chip (see below). `pyproject.toml` enforces `>=3.11`. |
| OS | macOS. Tested on macOS 26.6 with an Apple M1. |
| Internet | Needed for every run, because prices are downloaded from Yahoo Finance and Binance. |

### The one mistake to avoid

On Apple Silicon Macs (M1, M2, M3, …) there are often several Pythons installed, and the wrong one is easy to pick up:

- **Anaconda's `python3`** (for example `~/opt/anaconda3/bin/python3`) is often Python 3.9 with mixed numpy and pandas versions. It crashes with:
  `ValueError: numpy.dtype size changed, may indicate binary incompatibility`
- **Intel Homebrew Python** (`/usr/local/opt/python@3.x`, `/usr/local/bin/python3.11` or `python3.13`) is an x86_64 build. It runs only through Rosetta, so it's slower and depends on Rosetta.

Use a Python whose `file` output includes `arm64`. Good choices are the installer from python.org (it installs to `/Library/Frameworks/Python.framework/...` and is a universal build) or Homebrew installed under `/opt/homebrew`.

Check a candidate before using it:

```bash
file -L /Library/Frameworks/Python.framework/Versions/3.14/bin/python3.14
```

The output must mention `arm64`.

### Steps

Run these from the project folder. Use the full path to the Python you checked, not a bare `python3`.

```bash
/Library/Frameworks/Python.framework/Versions/3.14/bin/python3.14 -m venv .venv
```

```bash
.venv/bin/python -m pip install --upgrade pip
```

```bash
.venv/bin/python -m pip install -r requirements.txt
```

### Verify

```bash
.venv/bin/python -c "import platform, sys; print(sys.version.split()[0], platform.machine())"
```

This must print a version of 3.11 or newer followed by `arm64`.

```bash
.venv/bin/python -m pytest -q
```

All tests must pass. The last check succeeded with 67 passed.

### Hand-off for a non-technical user

1. Make sure `run.command` is executable. It is committed that way, but if needed run `chmod +x run.command`.
2. Drag `run.command` to the Dock or the desktop. In Finder, hold Cmd+Option while dragging to make an alias.
3. The first time it's opened, macOS may block it. Right-click it, choose **Open**, then confirm **Open** in the dialog. This is needed only once.
4. Walk the user through one run (Part B) while you're there.

### Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| `numpy.dtype size changed` | Run with Anaconda's Python instead of `.venv` | Run `.venv/bin/python main.py`, or use `run.command` |
| `TypeError: unsupported operand type(s) for \|` | Python older than 3.10 | Rebuild `.venv` with Python 3.11 or newer |
| `Bad CPU type in executable` | Intel Python on a Mac without Rosetta | Rebuild `.venv` with an arm64 Python |
| "Setup has not been done yet" from `run.command` | `.venv` is missing | Do the steps above |
| No charts and download errors | No internet, or a wrong ticker | Check the connection and use Yahoo-style tickers (`AAPL`, `VOD.L`, `7203.T`) |

---

## Part B: Making charts (for the everyday user)

1. **Double-click** the **run** icon (the file called `run.command`). A black window opens.
2. It asks for a **ticker**, which is the short name of a stock. Type one, for example `AAPL` for Apple, and press **Enter**.
   - If you press **Enter** without typing anything, it makes charts for *every* stock it knows. That takes a very long time.
3. It asks for a **start year**. Type a year, for example `2020`, and press **Enter**.
4. Wait until it says **Done**. A folder opens with your pictures, one picture per year.
5. Press **Enter** to close the black window.

Your pictures are always kept in the **screenshots** folder inside the project folder. Each run gets its own new folder, so old pictures are never deleted.

**If something goes wrong:** take a photo of the black window and send it to whoever set this up.
