# Copilot Instructions: Local Development Environment Docs

This workspace is the user's Windows 11 local development environment documentation project.

Project root:

```text
D:\local-dev-env-docs
```

Environment documents:

```text
D:\local-dev-env-docs\docs
```

Agent skills:

```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
D:\local-dev-env-docs\.agents\skills\windows_new_device_env_bootstrap_skill
```

Reports:

```text
D:\local-dev-env-docs\reports
D:\local-dev-env-docs\reports\new_device_env_bootstrap
```

## Read Documents On Demand

Do not read all environment documents by default. Read only the documents needed for the task.

- Python, uv, pip, virtual environments, Python projects, dependency installation, script execution:
  read `docs/windows11_python_uv_environment_memory_clean.md`.

- Git, GitHub, clone, commit, push, pull, branches, credentials, VS Code command line:
  read `docs/windows11_git_vscode_environment_memory_clean.md`.

- Node.js, npm, npx, frontend projects, Vite, Vue, React, Next.js, npm global tools, npm cache:
  read `docs/windows11_nodejs_npm_environment_memory_clean.md`.

- Rust, Cargo, rustup, rustfmt, Clippy, rust-analyzer, MSVC, Windows SDK, crates.io:
  read `docs/windows11_rust_environment_memory_clean.md`.

- Network, proxy, v2rayN, GitHub access failure, npm/pip/uv/Cargo download failure:
  read `docs/windows11_network_proxy_environment.md`.

- Environment audit for an already documented machine, or documentation synchronization after a tool/path/version change:
  read `.agents/skills/windows_dev_env_audit_skill/SKILL.md` and follow it.

- New device, undocumented device, first-time environment discovery, or initial memory document generation:
  read `.agents/skills/windows_new_device_env_bootstrap_skill/SKILL.md` and follow it.

## Baseline Environment Rules

- OS: Windows 11.
- Shell: prefer PowerShell.
- Development environment is mainly concentrated on drive D.
- Python/uv projects should be under `D:\python\projects`.
- Node.js/frontend projects should be under `D:\nodejs\projects`.
- Rust projects should be under `D:\rust\projects`.
- Python interpreter: `D:\python\python312\python.exe`.
- uv executable: `D:\python\uv\bin\uv.exe`.
- Each uv project should use a project-local `.venv`.
- Python dependencies should be managed with `uv add`, `uv run`, and `uv sync`; do not install into global Python by default.
- Git is installed under `D:\git\Git`.
- Git default branch is `main`.
- Git credentials use Git Credential Manager.
- VS Code CLI `code` is available.
- Rust/Cargo commands are under `D:\rust\cargo\bin`; the default Windows target is `x86_64-pc-windows-msvc`.
- Visual Studio Build Tools is installed under `D:\vs\BuildTools`.
- v2rayN uses TUN / virtual network adapter mode, usually on port `10808`.
- Do not write global proxy or mirror settings for Git, npm, pip, uv, or Cargo by default.

## Prohibited Default Actions

Do not do the following unless the user explicitly asks:

- Reinstall Python, uv, Git, Node.js, VS Code, Rust, Visual Studio Build Tools, or v2rayN.
- Move the development environment back to drive C.
- Modify PATH, environment variables, npm prefix, uv directories, or Git global configuration.
- Write global Git/npm/pip/uv/Cargo proxy or mirror settings.
- Create projects under `C:\WINDOWS\system32`.
- Read all environment documents indiscriminately.
- Modify system configuration during an audit.
- Overwrite existing files under `docs` with generated new-device drafts unless the user explicitly asks.

## Existing Device Audit Rule

If asked to check whether the real environment matches the documents:

1. Read `.agents/skills/windows_dev_env_audit_skill/SKILL.md`.
2. Run the PowerShell audit script.
3. Generate outputs in `reports`.
4. Compare reports with `docs`.
5. Update only inconsistent Markdown documents.
6. Do not change the system configuration.

The audit script writes:

```text
D:\local-dev-env-docs\reports\windows_dev_env_audit_report.md
D:\local-dev-env-docs\reports\windows_dev_env_audit_snapshot.json
```

## New Device Bootstrap Rule

If asked to handle a new or undocumented Windows development device:

1. Read `.agents/skills/windows_new_device_env_bootstrap_skill/SKILL.md`.
2. Run the PowerShell bootstrap discovery script.
3. Generate outputs under `reports\new_device_env_bootstrap`.
4. Review the generated draft docs before promoting them.
5. Do not overwrite files under `docs` unless the user explicitly requests it.
6. Do not change the system configuration.

The bootstrap script writes draft documents to:

```text
D:\local-dev-env-docs\reports\new_device_env_bootstrap\generated_docs
```

If this workspace cannot access the user's local path, state that clearly and ask the user to provide the relevant Markdown documents, audit report, or bootstrap report.
