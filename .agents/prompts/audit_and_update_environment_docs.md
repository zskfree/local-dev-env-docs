# Audit and Update Environment Docs

Follow this procedure:

1. Read `.agents/skills/windows_dev_env_audit_skill/SKILL.md`.
2. Run the audit script:

```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

3. Read:

```text
reports\windows_dev_env_audit_report.md
reports\windows_dev_env_audit_snapshot.json
```

4. Compare the reports with the Markdown files under `docs`.

5. Update only the inconsistent Markdown environment documents.

6. Do not modify system configuration. Do not change PATH, environment variables, npm prefix, uv directories, Git global config, or proxy settings.

7. Summarize:
   - what was checked
   - what matched
   - what changed
   - which docs were updated
   - any manual confirmation needed
