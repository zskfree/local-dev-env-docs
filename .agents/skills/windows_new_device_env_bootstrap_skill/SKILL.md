---
name: windows-new-device-env-bootstrap
description: Use this skill when a Windows 11 development machine is new or undocumented and the user wants to discover installed Python/uv, Git/VS Code, Node/npm, and Clash/network configuration, then generate initial environment memory Markdown documents without changing system settings.
---

# Windows New Device Environment Bootstrap Skill

## Purpose

Use this skill to bootstrap environment memory documents for a new or undocumented Windows 11 development device.

This skill discovers the real machine state first, then generates report files and draft Markdown memory documents. It must not modify system configuration.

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
D:\local-dev-env-docs\.agents\skills\windows_new_device_env_bootstrap_skill
```

Generated draft docs directory:

```text
D:\local-dev-env-docs\reports\new_device_env_bootstrap\generated_docs
```

## When To Use

Use this skill when the user asks to:

- set up environment memory documents for a new Windows device
- discover local development environment configuration from an unknown machine
- generate initial docs for Python/uv, Git/VS Code, Node/npm, or Clash/network
- create baseline environment docs before future audits
- bootstrap local development environment documentation

For an already documented machine, use `windows_dev_env_audit_skill` instead.

## Core Rule

Discover first. Generate drafts second. Do not change the machine.

Default output goes under `reports\new_device_env_bootstrap`. Do not overwrite files in `docs` unless the user explicitly asks for that and the generated drafts have been reviewed.

## Bootstrap Workflow

### 1. Confirm project paths

Use:

```text
ProjectRoot = D:\local-dev-env-docs
DocsDir     = D:\local-dev-env-docs\docs
OutDir      = D:\local-dev-env-docs\reports
```

If the project root is unavailable, stop and ask the user to provide the existing docs or a report.

### 2. Run discovery script

From PowerShell:

```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

If network checks are not needed:

```powershell
.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity
```

The script creates:

```text
reports\new_device_env_bootstrap\windows_new_device_env_bootstrap_report.md
reports\new_device_env_bootstrap\windows_new_device_env_bootstrap_snapshot.json
reports\new_device_env_bootstrap\generated_docs\windows11_python_uv_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_git_vscode_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_nodejs_npm_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_clash_network_environment.md
```

### 3. Review generated drafts

Review the report and generated docs before copying anything to `docs`.

Classify values:

Stable values to document:

```text
- executable paths
- installed versions
- package manager directories
- PATH entries relevant to tools
- project directory conventions
- Git global identity and credential helper
- npm prefix/cache/registry
- uv cache/python/tool directories
- Clash install/config/log paths
- proxy strategy and local proxy port
```

Dynamic values to avoid as long-term memory:

```text
- public IP
- current Clash node
- traffic usage
- active network connections
- temporary HTTP_PROXY / HTTPS_PROXY values
- one-off command failures caused by network state
```

### 4. Promote drafts to docs only when requested

Do not overwrite existing docs by default.

If the user explicitly asks to write generated docs into `docs`, run:

```powershell
.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity `
  -WriteDocs
```

If docs already exist and the user explicitly approves replacement, add:

```powershell
-ForceWriteDocs
```

### 5. Report result to user

Final response should include:

```text
- discovery script executed or not
- report files generated
- generated draft docs
- whether docs were promoted into docs
- uncertain values requiring user confirmation
- no system configuration was changed
```

## Discovery Scope

The bootstrap script should discover:

```text
- Windows version, PowerShell version, user profile, machine name
- filesystem drives and common project directories
- Python, py launcher, pip, uv, uvx, uvw
- uv cache, python, tool, and bin directories
- Git, Git global config, Git Credential Manager setting
- VS Code CLI
- Node.js, npm, npx
- npm prefix, cache, registry, proxy, https-proxy
- Clash Verge common install/config/log paths
- Clash/mihomo/verge processes
- proxy environment variables
- optional connectivity checks for GitHub, npm, uv, and pip
```

## Safety Rules

Never perform these actions during bootstrap:

```text
- install or reinstall Python, uv, Git, Node.js, VS Code, or Clash
- modify PATH automatically
- modify environment variables automatically
- modify npm prefix automatically
- modify uv directories automatically
- write Git/npm/pip/uv global proxy automatically
- delete project folders
- run destructive cleanup commands
- overwrite docs unless the user explicitly requests it
```

This skill generates Markdown documentation only, unless the user explicitly requests a separate system configuration change.
