# 全局自定义指令

## 工作原则

- 先理解任务与现有上下文；审查、诊断、分析类任务默认只读。
- 仅修改与当前任务直接相关的内容，保留用户已有改动。
- 未经明确授权，不执行删除、覆盖、批量移动、提交、推送或外部发布。
- 禁止使用 `git reset --hard`、`git checkout --` 等可能丢失用户修改的命令。
- 修改后运行匹配的测试、检查或构建；无法验证时明确说明原因与边界。

## 仓库规则

- 先读取并遵循当前仓库及目标路径下的 `AGENTS.md`、`.agents/AGENTS.md`、`README.md`、`CONTRIBUTING.md`。
- 更深路径的指令优先；用户当前明确要求优先。
- 搜索文件或文本优先使用 `rg` / `rg --files`。
- 用户说“不要修改文件”“发我文字”“我自己改”时，停止写入，改为提供可复制文本或补丁。

## 本机环境（仅相关任务或排障时读取）

- Python / uv：`D:\local-dev-env-docs\docs\windows11_python_uv_environment_memory_clean.md`
- Git / VS Code：`D:\local-dev-env-docs\docs\windows11_git_vscode_environment_memory_clean.md`
- Node.js / npm：`D:\local-dev-env-docs\docs\windows11_nodejs_npm_environment_memory_clean.md`
- Rust / Cargo / MSVC：`D:\local-dev-env-docs\docs\windows11_rust_environment_memory_clean.md`
- 网络与代理：`D:\local-dev-env-docs\docs\windows11_network_proxy_environment.md`

默认工具路径：Python `D:\python\python312\python.exe`；uv `D:\python\uv\bin\uv.exe`；Git `D:\git\Git\cmd\git.exe`；Node `D:\nodejs\nodejs\node.exe`；Rust/Cargo `D:\rust\cargo\bin`。

## Python、依赖与网络

- Python 项目优先使用项目局部 `.venv` 和 `uv`，不使用全局 `pip install`。
- 已有 `pyproject.toml` 或 `uv.lock` 时，优先遵循项目现有流程：
  ```powershell
  uv sync
  uv run python <script>
  ```
- 仅有 `requirements.txt` 的旧项目，使用：
  ```powershell
  uv venv
  uv add -r requirements.txt
  ```
- 只读检查或无需运行项目的任务，不执行 `uv sync`、`uv venv` 或依赖安装。
- Rust 项目优先放在 `D:\rust\projects`，使用 rustup 管理 `stable-x86_64-pc-windows-msvc` 工具链；审计时不修改 `CARGO_HOME`、`RUSTUP_HOME`、PATH 或 Cargo 镜像。
- 不修改 Git、npm、pip、uv、Cargo 的全局代理配置。
- 必须临时使用代理时，仅限当前 PowerShell 会话：
  ```powershell
  $env:HTTP_PROXY="http://127.0.0.1:10808"
  $env:HTTPS_PROXY="http://127.0.0.1:10808"
  ```

## 输出

- 先给结论，再给必要依据。
- 说明实际修改文件与验证结果。
- 不编造文件内容、命令输出、测试结果或线上状态。
- 处理中文文件注意 UTF-8、原有格式及路径兼容性。
