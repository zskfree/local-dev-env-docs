---
name: windows-dev-env-audit
description: Use this skill when the user wants to audit an already documented Windows 11 local development environment, compare the real Python/uv, Git/VS Code, Node/npm, and Clash/network configuration against docs, and update only the affected Markdown memory documents without changing system settings.
---

# Windows Dev Environment Audit Skill

## Purpose

Use this skill to verify whether the user's real Windows 11 local development environment matches the Markdown environment memory documents stored in this project.

This skill is for documentation maintenance. It updates Markdown environment documents when the real environment has changed. It must not modify system configuration.

## Project Paths

Default project root:

```text
D:\local-dev-env-docs
```

Documentation directory:

```text
D:\local-dev-env-docs\docs
```

Reports directory:

```text
D:\local-dev-env-docs\reports
```

Skill directory:

```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
```

Main documents:

```text
docs\windows11_python_uv_environment_memory_clean.md
docs\windows11_git_vscode_environment_memory_clean.md
docs\windows11_nodejs_npm_environment_memory_clean.md
docs\windows11_clash_network_environment.md
```

## When To Use

Use this skill when the user asks to:

- 核查本机环境配置
- 检查环境文档是否准确
- 更新开发环境记忆文档
- 检查 Python / uv / Git / VS Code / Node / Clash 版本是否和文档一致
- 环境更新后同步记忆文档
- verify local dev environment docs
- update environment memory docs

## Core Rule

Audit the real machine first.  
Then compare the audit report with the Markdown documents.  
If the real environment changed, update only the affected Markdown documents.

Do not modify the user's system configuration unless explicitly requested.

## Audit Workflow

### 1. Locate project paths

Use:

```text
ProjectRoot = D:\local-dev-env-docs
DocsDir     = D:\local-dev-env-docs\docs
OutDir      = D:\local-dev-env-docs\reports
```

Check that `DocsDir` contains the main environment documents.

### 2. Run audit script

From PowerShell:

```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

If network checks are not needed:

```powershell
.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity
```

The script creates:

```text
reports\windows_dev_env_audit_report.md
reports\windows_dev_env_audit_snapshot.json
```

### 3. Compare report with docs

Compare the audit report against the relevant Markdown documents.

Classify differences:

Critical differences:

```text
- executable path changed
- PATH or environment variable changed
- uv directory changed
- npm prefix/cache changed
- Git global configuration changed
- proxy strategy or port changed
- project directory convention changed
```

Normal differences:

```text
- version number changed
- command output format changed
- minor tool update without path or behavior change
```

Dynamic differences to ignore:

```text
- Clash current node
- public IP
- traffic usage
- active connections
- subscription usage
- temporary PowerShell HTTP_PROXY / HTTPS_PROXY values
```

### 4. Update Markdown documents

When differences are real and relevant:

1. Update only the affected document under `docs`.
2. Keep the document concise.
3. Update the latest verification time or record time.
4. Update the quick summary section.
5. Do not rewrite unrelated sections.
6. Do not modify system configuration.

### 5. Report result to user

Final response should include:

```text
- audit script executed or not
- report files generated
- documents checked
- items that matched
- items that changed
- documents updated
- manual confirmation needed, if any
```

## Audit Scope

### Python / uv

Audit commands:

```powershell
python --version
where.exe python
py -3.12 --version
python -m pip --version
uv --version
where.exe uv
where.exe uvx
where.exe uvw
uv cache dir
uv python dir
uv python dir --bin
uv tool dir
uv tool dir --bin
```

Environment variables:

```powershell
$env:UV_INSTALL_DIR
$env:UV_CACHE_DIR
$env:UV_PYTHON_INSTALL_DIR
$env:UV_PYTHON_BIN_DIR
$env:UV_TOOL_DIR
$env:UV_TOOL_BIN_DIR
```

Expected convention:

```text
Python / uv projects: D:\python\projects
Each uv project uses project-local .venv
```

### Git / VS Code

Audit commands:

```powershell
git --version
where.exe git
git config --global --list
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global credential.helper
git config --global core.editor
code --version
where.exe code
```

Expected convention:

```text
Git installed under D:\git\Git
Default branch: main
Credential helper: manager
VS Code CLI: code available
```

### Node.js / npm

Audit commands:

```powershell
node -v
where.exe node
npm -v
where.exe npm
npx -v
where.exe npx
npm config get prefix
npm config get cache
npm config get registry
npm config get proxy
npm config get https-proxy
```

Expected convention:

```text
Node.js / frontend projects: D:\nodejs\projects
npm global packages: D:\nodejs\npm-global
npm cache: D:\nodejs\npm-cache
```

### Clash / Network

Audit checks:

```powershell
Test-Path "E:\App\clash\Clash Verge\clash-verge.exe"
Test-Path "E:\App\clash\Clash Verge\verge-mihomo.exe"
Test-Path "E:\App\clash\Clash Verge\verge-mihomo-alpha.exe"
Test-Path "C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev"
Test-Path "C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev\logs"
Get-Process | Where-Object { $_.ProcessName -match "clash|verge|mihomo" }
```

Optional connectivity checks:

```powershell
git ls-remote https://github.com/git/git.git HEAD
npm view react version
uv python list
python -m pip index versions pandas
```

Expected network rule:

```text
Clash Verge uses TUN / virtual network adapter mode.
Common proxy port: 7897.
Do not write global proxy into Git, npm, pip, or uv by default.
Use temporary PowerShell HTTP_PROXY / HTTPS_PROXY only for troubleshooting.
```

## Safety Rules

Never perform these actions during an audit:

```text
- reinstall Python, uv, Git, Node.js, VS Code, or Clash
- modify PATH automatically
- modify environment variables automatically
- modify npm prefix automatically
- modify uv directories automatically
- write Git/npm/pip/uv global proxy automatically
- delete project folders
- run destructive cleanup commands
```

This skill updates Markdown documentation only, unless the user explicitly requests system changes.

