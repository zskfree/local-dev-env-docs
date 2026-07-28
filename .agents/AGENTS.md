# Windows 11 本地开发环境与 Agent 行为规范

在这台 Windows 11 电脑上执行任何任务或在本仓库协作时，必须严格遵守以下全局环境与开发规范：

---

## 1. 核心开发环境规范

* **Python / uv**：
  * **主解释器**：`D:\python\python312\python.exe` (Python 3.12.10)
  * **uv 可执行文件**：`D:\python\uv\bin\uv.exe`
  * **依赖原则**：必须优先使用 `uv` 管理项目依赖，强制使用项目局部 `.venv`。**绝对严禁**使用全局 `pip install` 安装日常依赖。
* **Git / VS Code**：
  * **Git**：`D:\git\Git\cmd\git.exe`，默认初始化分支为 `main`，凭据管理器为 `manager` (GCM)。
  * **编辑器**：VS Code (`"D:\vscode\Microsoft VS Code\bin\code" --wait`)。
* **Node.js / npm**：
  * **Node.js**：`D:\nodejs\nodejs\node.exe` (v24.16.0)
  * **全局与缓存路径**：全局包目录 `D:\nodejs\npm-global`，缓存目录 `D:\nodejs\npm-cache`。
* **Rust / Cargo / MSVC**：
  * **工具链**：`D:\rust\cargo\bin\rustc.exe`，默认 `stable-x86_64-pc-windows-msvc`。
  * **目录**：Cargo `D:\rust\cargo`，rustup `D:\rust\rustup`，项目 `D:\rust\projects`。
  * **构建工具**：Visual Studio Build Tools 位于 `D:\vs\BuildTools`。

---

## 2. 全局网络与代理排障约束

* **默认网络代理**：使用 `v2rayN`（Xray 内核），主要依靠 **TUN 模式（虚拟网卡模式）** 接管系统及命令行流量，本地入站端口 `10808`。
* **代理排障约束**：
  * 网络异常时，优先依赖 v2rayN 的 TUN 模式，一般不同时开启系统代理。
  * **绝对严禁**写入任何工具的全局代理配置（严禁执行 `git config --global http.proxy`、`npm config set proxy` 等命令）。
  * 若某次网络请求必须代理，仅限在当前 PowerShell 会话设置临时环境变量：
    ```powershell
    $env:HTTP_PROXY="http://127.0.0.1:10808"; $env:HTTPS_PROXY="http://127.0.0.1:10808"
    ```

---

## 3. Python / uv 项目标准执行流

处理 Python 项目时，必须遵循以下标准命令链：
* **新建项目**：`uv init` -> `uv python pin 3.12` -> `uv add <包名>` -> `uv run python <脚本>` -> `uv sync`
* **已有 uv 项目**：`uv sync` -> `uv run python <脚本>`
* **老旧项目 (仅 requirements.txt)**：`uv venv` -> `uv pip install -r requirements.txt` -> `uv run python <脚本>`
* **镜像源切换**：若官方源极慢或连接失败，允许附加国内镜像后缀：
  `--index-url https://pypi.tuna.tsinghua.edu.cn/simple` 或在 `pyproject.toml` 添加 `[[tool.uv.index]]` 节点。

---

## 4. 环境记忆无损审计与同步规范

当用户要求“检查/审计环境配置”、“同步环境记忆文档”或进行环境核查时，必须遵守以下步骤：

1. **读取 Agent Skill**：调取并遵循 `.agents/skills/windows_dev_env_audit_skill/SKILL.md`。
2. **运行只读审计脚本**：
   ```powershell
   cd D:\local-dev-env-docs
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 -ProjectRoot "D:\local-dev-env-docs" -DocsDir "D:\local-dev-env-docs\docs" -OutDir "D:\local-dev-env-docs\reports"
   ```
3. **差异比对分析**：读取 `reports/windows_dev_env_audit_report.md` 与 `snapshot.json`，比对 `docs/` 下的 Python、Git、Node、Rust、网络等记忆文档。
4. **增量增修文档**：仅更新产生**实效变更**（如软件升级、路径调整）的 Markdown 文档及核查时间戳；自动忽略当前节点、公网 IP、实时流量等动态扰动数据。
5. **系统只读红线**：审计过程绝对禁止修改操作系统的 PATH、环境变量、软件安装目录或全局代理设置。
