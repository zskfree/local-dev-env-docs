# Windows 11 Python / uv Environment Memory

Generated draft: 2026-05-27 17:43:31

Scope: Python, pip, uv, uvx, uvw, and Python project conventions

This file is generated from local discovery on a Windows 11 device. Review stable paths and conventions before promoting it into long-term memory.

## Summary

- Python version: Python 3.12.10
- Python paths:

```text
D:\python\python312\python.exe
C:\Users\zsk\AppData\Local\Microsoft\WindowsApps\python.exe
```

- py launcher: C:\Windows\py.exe
- pip version: pip 25.0.1 from D:\python\python312\Lib\site-packages\pip (python 3.12)
- uv version: uv 0.11.16 (135a36367 2026-05-21 x86_64-pc-windows-msvc)
- uv paths: D:\python\uv\bin\uv.exe
- uv cache dir: D:\python\uv\cache
- uv python dir: D:\python\uv\python
- uv python bin dir: D:\python\uv\python-bin
- uv tool dir: D:\python\uv\tools
- uv tool bin dir: D:\python\uv\tools-bin

## Project Convention

- Python projects directory: D:\python\projects
- Python projects directory exists: True

## Environment Variables

- UV_INSTALL_DIR: D:\python\uv\bin
- UV_CACHE_DIR: D:\python\uv\cache
- UV_PYTHON_INSTALL_DIR: D:\python\uv\python
- UV_PYTHON_BIN_DIR: D:\python\uv\python-bin
- UV_TOOL_DIR: D:\python\uv\tools
- UV_TOOL_BIN_DIR: D:\python\uv\tools-bin

## Rules

- Prefer project-local .venv for uv projects.
- Prefer uv add, uv run, and uv sync for project dependencies.
- Do not install dependencies into global Python by default.
