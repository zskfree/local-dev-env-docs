# Windows 11 本地开发环境与 Agent 行为规范

在这台 Windows 11 电脑上执行任务时，必须遵守以下规范（**仅在遇到对应模块复杂疑难或排障时按需读取记忆链接，切勿默认读取全量文档**）：

## 1. 核心开发环境
- **Python / uv** [仅排障时按需读取](file:///d:/local-dev-env-docs/docs/windows11_python_uv_environment_memory_clean.md)：
  - 解释器：`D:\python\python312\python.exe`
  - uv 可执行文件：`D:\python\uv\bin\uv.exe`
  - 必须优先使用 `uv` 管理依赖，强制使用项目局部 `.venv`，**严禁**使用全局 `pip install` 安装日常依赖。
- **Git / VS Code** [仅排障时按需读取](file:///d:/local-dev-env-docs/docs/windows11_git_vscode_environment_memory_clean.md)：
  - Git：`D:\git\Git\cmd\git.exe`，默认分支 `main`，凭据助手 `manager`。
  - 编辑器：VS Code (`"D:\vscode\Microsoft VS Code\bin\code" --wait`)。
- **Node.js / npm** [仅排障时按需读取](file:///d:/local-dev-env-docs/docs/windows11_nodejs_npm_environment_memory_clean.md)：
  - Node.js：`D:\nodejs\nodejs\node.exe`
  - npm 全局目录：`D:\nodejs\npm-global`，缓存 `D:\nodejs\npm-cache`。

## 2. 全局网络与代理排障 [仅排障时按需读取](file:///d:/local-dev-env-docs/docs/windows11_network_proxy_environment.md)
- **默认代理**：使用 `v2rayN` (Xray)，主要依靠 **TUN 模式（虚拟网卡模式）** 接管系统及命令行流量（系统代理默认关闭），本地入站端口 `10808`。
- **排障约束**：
  - 网络异常时，优先依赖系统 TUN 模式。
  - **严禁**写入任何工具的全局代理配置（绝对禁止执行如 `git config --global http.proxy`、`npm config set proxy` 等命令）。
  - 若必须代理，仅限在当前 PowerShell 会话设置临时变量：
    `$env:HTTP_PROXY="http://127.0.0.1:10808"; $env:HTTPS_PROXY="http://127.0.0.1:10808"`

## 3. Python / uv 项目执行流
处理 Python 项目时，必须遵循以下标准命令链：
- **新建项目**：`uv init` -> `uv python pin 3.12` -> `uv add <包名>` -> `uv run python <脚本>` -> `uv sync`。
- **已有 uv 项目**：`uv sync` -> `uv run python <脚本>`。
- **老旧项目 (仅 requirements.txt)**：`uv venv` -> `uv pip install -r requirements.txt` -> `uv run python <脚本>`。
- **依赖镜像源**：若遇到官方源下载极慢或失败，允许附加国内镜像后缀进行安装：
  `--index-url https://pypi.tuna.tsinghua.edu.cn/simple` 
  或向 `pyproject.toml` 中添加 `[[tool.uv.index]]` 节点指向清华源。

## 4. 回复要求
- 1. 请始终用中文（简体）进行回复。
- 2. 必须完全以简体中文来进行内部推理和思考过程，这是一项严格的规定。
