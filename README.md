# Windows 11 Local Development Environment Documentation Project

## Project Purpose

This repository records and maintains the user's Windows 11 local development environment documents, including Python/uv, Git/VS Code, Node.js/npm, and Clash Verge network/proxy configuration.

It also includes an Agent Skill for auditing the real local machine against the Markdown environment documents. The audit workflow updates documentation only. It must not automatically modify the operating system, PATH, environment variables, proxies, npm prefix, uv directories, or Git global configuration.

## Recommended Project Path

```text
D:\local-dev-env-docs
```

## Directory Structure

```text
D:\local-dev-env-docs
├─ README.md
├─ .gitignore
├─ .github
│  └─ copilot-instructions.md
├─ docs
│  ├─ windows11_clash_network_environment.md
│  ├─ windows11_git_vscode_environment_memory_clean.md
│  ├─ windows11_nodejs_npm_environment_memory_clean.md
│  └─ windows11_python_uv_environment_memory_clean.md
├─ .agents
│  ├─ prompts
│  │  └─ audit_and_update_environment_docs.md
│  └─ skills
│     └─ windows_dev_env_audit_skill
│        ├─ README.md
│        ├─ SKILL.md
│        └─ scripts
│           └─ audit_windows_dev_env.ps1
└─ reports
   ├─ .gitkeep
   ├─ windows_dev_env_audit_report.md
   └─ windows_dev_env_audit_snapshot.json
```

## Main Environment Documents

The environment documents are stored in:

```text
D:\local-dev-env-docs\docs
```

Main documents:

```text
windows11_python_uv_environment_memory_clean.md
windows11_git_vscode_environment_memory_clean.md
windows11_nodejs_npm_environment_memory_clean.md
windows11_clash_network_environment.md
```

## Agent Skill

Skill path:

```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
```

The skill checks the real Windows 11 environment and writes audit outputs to:

```text
D:\local-dev-env-docs\reports
```

Run manually in PowerShell:

```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

Optional: skip network tests.

```powershell
.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity
```

## Standard AI Request

When an AI agent is working inside this repository, use:

```text
Please follow .agents/skills/windows_dev_env_audit_skill/SKILL.md.
Audit the current Windows 11 development environment, generate reports in reports, compare them with docs, and update only the inconsistent Markdown environment documents.
Do not modify system configuration.
```

## Safety Rules

- Do not reinstall Python, uv, Git, Node.js, VS Code, or Clash Verge unless explicitly requested.
- Do not modify PATH, environment variables, npm prefix, uv directories, or Git global configuration by default.
- Do not write global Git/npm/pip/uv proxy by default.
- Do not create projects under `C:\WINDOWS\system32`.
- Do not update documents based on dynamic Clash state such as current node, public IP, traffic usage, or active connections.
