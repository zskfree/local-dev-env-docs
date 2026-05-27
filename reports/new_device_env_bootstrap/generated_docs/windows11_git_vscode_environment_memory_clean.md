# Windows 11 Git / VS Code Environment Memory

Generated draft: 2026-05-27 17:43:31

Scope: Git, Git global configuration, credentials, and VS Code CLI

This file is generated from local discovery on a Windows 11 device. Review stable paths and conventions before promoting it into long-term memory.

## Summary

- Git version: git version 2.54.0.windows.1
- Git paths: D:\git\Git\cmd\git.exe
- Git user.name: zskksz
- Git user.email: m13263474893@gmail.com
- Git default branch: main
- Git credential helper: manager
- Git core.editor: "D:\vscode\Microsoft VS Code\bin\code" --wait
- VS Code version:

```text
1.121.0
f6cfa2ea2403534de03f069bdf160d06451ed282
x64
```

- VS Code CLI paths:

```text
D:\vscode\Microsoft VS Code\bin\code
D:\vscode\Microsoft VS Code\bin\code.cmd
```


## Global Git Config

- git config --global --list:

```text
core.editor="D:\vscode\Microsoft VS Code\bin\code" --wait
user.name=zskksz
user.email=m13263474893@gmail.com
init.defaultbranch=main
credential.helper=manager
safe.directory=D:/python/projects/Minimalist New Tab
```


## Rules

- Keep default branch as main when that matches the real global config.
- Use Git Credential Manager when configured.
- Do not rewrite Git global proxy settings by default.
