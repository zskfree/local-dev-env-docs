# Windows Dev Environment Audit Comparison

Generated at: 2026-05-27 17:26

## Reports Generated

- `reports\windows_dev_env_audit_report.md`
- `reports\windows_dev_env_audit_snapshot.json`

## Documents Checked

- `docs\windows11_python_uv_environment_memory_clean.md`
- `docs\windows11_git_vscode_environment_memory_clean.md`
- `docs\windows11_nodejs_npm_environment_memory_clean.md`
- `docs\windows11_clash_network_environment.md`

## Matched Items

- Python 3.12.10, pip 25.0.1, uv 0.11.16, uv paths, uv cache/tool/Python directories.
- Git path, Git 2.54.0.windows.1, default branch `main`, credential helper `manager`, VS Code editor, VS Code 1.121.0.
- Node.js v24.16.0, npm/npx 11.13.0, npm prefix/cache, npm registry, no npm global proxy.
- Clash Verge install/config/log paths, executable presence, TUN/proxy strategy, port 7897, no current PowerShell proxy environment variables.
- Connectivity checks succeeded for GitHub, npm, uv Python list, and pip index.

## Changed Items

- No stable environment differences were found between the new audit snapshot and the Markdown environment documents.

## Documents Updated

- `docs\windows11_python_uv_environment_memory_clean.md`
  - Refreshed latest audit time only.
- `docs\windows11_git_vscode_environment_memory_clean.md`
  - Refreshed latest audit time only.
- `docs\windows11_nodejs_npm_environment_memory_clean.md`
  - Refreshed latest audit time only.
- `docs\windows11_clash_network_environment.md`
  - Refreshed latest audit time only.

## Manual Confirmation Needed

- None for stable environment documentation.
- Dynamic Clash details such as current node, public IP, traffic usage, and active connections were not written into long-term docs.
- The `pip index` connectivity check emitted pip's experimental-command warning and an available pip update notice; this is informational and was not treated as an environment mismatch.
