# Windows Dev Environment Audit Skill

This skill audits the user's Windows 11 development environment and helps keep the Markdown environment documents in sync with the real machine state.

## Location

Recommended location:

```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
```

## Main Script

```text
scripts\audit_windows_dev_env.ps1
```

## Run

```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

## Output

```text
D:\local-dev-env-docs\reports\windows_dev_env_audit_report.md
D:\local-dev-env-docs\reports\windows_dev_env_audit_snapshot.json
```

## Scope

The skill checks:

- Python / uv / pip
- Git / VS Code
- Node.js / npm / npx
- Clash Verge / network proxy basics
- optional GitHub/npm/uv/pip connectivity

## Safety

This skill does not modify system configuration. It only generates audit reports.  
An AI agent may use the reports to update Markdown documents under `docs`.
