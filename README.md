<p align="center">
  <img src="assets/readme/hero_banner.svg" alt="Windows 11 本地开发环境记忆与审计库 Banner" width="100%">
</p>

<p align="center">
  <a href="https://www.microsoft.com/windows/windows-11"><img src="https://img.shields.io/badge/OS-Windows%2011-0078D4?style=for-the-badge&logo=windows11&logoColor=white" alt="Windows 11"></a>
  <a href="https://learn.microsoft.com/powershell/"><img src="https://img.shields.io/badge/Shell-PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white" alt="PowerShell"></a>
  <a href="https://docs.astral.sh/uv/"><img src="https://img.shields.io/badge/Python-3.12%20%7C%20uv-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python & uv"></a>
  <a href="https://nodejs.org/"><img src="https://img.shields.io/badge/Node.js-v24.16%20%7C%20npm%2011-5FA04E?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js & npm"></a>
  <a href="https://www.rust-lang.org/"><img src="https://img.shields.io/badge/Rust-1.97%20%7C%20Cargo-000000?style=for-the-badge&logo=rust&logoColor=white" alt="Rust & Cargo"></a>
  <a href="https://git-scm.com/"><img src="https://img.shields.io/badge/Git-2.54.0-F05032?style=for-the-badge&logo=git&logoColor=white" alt="Git"></a>
</p>

---

## 📌 项目定位 (What & Why)

**Windows 11 本地开发环境记忆与自动化审计库** 是一个专门针对 Windows 11 本地多语言开发环境（Python/uv、Git/VS Code、Node.js/npm、Rust/Cargo/MSVC、v2rayN 网络代理）打造的**持久化记忆与无损核查体系**。

### 为什么需要本项目？
* 🤖 **AI 上下文对齐**：大模型在跨会话协作时，容易默认给出全局 `pip install`、改动 C 盘路径、写入全局 Git/npm 代理等错误建议。本项目为 AI 助手提供 authoritative（权威）且实时的环境规范。
* 🛡️ **绝对安全只读核查**：内置 Agent Skill 审计工作流，只生成差异对比报告，**严禁且绝不自动修改**操作系统的 PATH、环境变量、代理设置或软件安装目录。
* 📂 **D 盘集中式规范**：严格管理软件安装、全局缓存、依赖工具及开发项目统一落盘 D 盘，保持 C 盘干爽。

---

## 🔄 审计与记忆更新工作流 (Workflow)

<p align="center">
  <img src="assets/readme/architecture_workflow.svg" alt="审计与记忆更新自动化工作流图解" width="100%">
</p>

1. **真实环境无损检测**：运行 PowerShell 审计脚本，采集底层系统、环境变量、软件版本及代理连通性状态。
2. **差异比对与决策**：对比 `docs/` 下的记忆文件，自动生成 Markdown 报告与 JSON 差异快照（自动过滤出口 IP/实时流量等动态扰动数据）。
3. **记忆文档同步**：仅对发生**真实、有效变更**（如软件版本升级）的 Markdown 记忆文档进行增量修补。

---

## 📚 核心环境记忆文档 (Memory Documents)

所有持久化环境 memory 文档统一存储于 `docs/` 目录中：

| 记忆文档 | 涵盖模块 | 核心决策口径 |
| :--- | :--- | :--- |
| 🐍 [python_uv_memory.md](file:///D:/local-dev-env-docs/docs/windows11_python_uv_environment_memory_clean.md) | Python 3.12, uv, pip, .venv | 严禁全局 `pip install`；优先 `uv` 依赖管理；各项目独立局部 `.venv` |
| 🐙 [git_vscode_memory.md](file:///D:/local-dev-env-docs/docs/windows11_git_vscode_environment_memory_clean.md) | Git 2.54, VS Code, GCM | D 盘 Git 命令；默认 `main` 分支；GCM 凭据托管；VS Code 作为默认编辑器 |
| 🟢 [node_npm_memory.md](file:///D:/local-dev-env-docs/docs/windows11_nodejs_npm_environment_memory_clean.md) | Node.js 24, npm 11, npx | 全局包 `D:\nodejs\npm-global`；缓存 `D:\nodejs\npm-cache`；官方源优先 |
| 🦀 [rust_memory.md](file:///D:/local-dev-env-docs/docs/windows11_rust_environment_memory_clean.md) | Rust, Cargo, rustup, MSVC, Windows SDK | D 盘工具链与项目；默认 MSVC 目标；不自动修改持久环境变量或 Cargo 镜像 |
| 🌐 [network_proxy.md](file:///D:/local-dev-env-docs/docs/windows11_network_proxy_environment.md) | v2rayN, Xray, TUN 模式, 端口 | 优先依靠 **TUN 模式**接管流量，一般不同时开启系统代理，严禁写入工具级全局代理 |
| 📝 [global_rules_prompt.md](file:///D:/local-dev-env-docs/docs/windows11_global_dev_environment_rules_prompt.md) | 全局自定义指令 / System Prompt | 整合 Python/uv、Git/VS Code、Node/npm、Rust/Cargo/MSVC 及 v2rayN 规范的标准 Agent 全局 Prompt，自动同步维护 |

---

## ⚡ 快速使用 (Getting Started)

### 1. 手动运行环境审计脚本
在 PowerShell 中执行以下命令（支持 Process 级别 Bypass 权限运行）：

```powershell
# 进入项目根目录
cd D:\local-dev-env-docs

# 绕过当前进程执行策略并运行审计脚本
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

> 💡 **跳过网络测试选项**：若无需测试 GitHub / npm 线上连通性，可附加 `-SkipConnectivity` 参数。

### 2. 标准 AI Agent 交互指令
当大模型 Agent 在本仓库工作或用户请求检查配置时，可直接发送：

```text
请遵循 .agents/skills/windows_dev_env_audit_skill/SKILL.md。
审计当前 Windows 11 开发环境，在 reports 目录下生成差异报告，与 docs/ 文档比对并仅更新产生实效变更的记忆文件。
切勿修改任何系统级配置。
```

---

## 📁 目录结构 (Directory Structure)

```text
D:\local-dev-env-docs
├─ README.md                                           # 项目首页（本文件）
├─ assets/
│  └─ readme/                                          # README 专有 SVG 视觉组件
│     ├─ hero_banner.svg
│     └─ architecture_workflow.svg
├─ docs/                                               # 核心持久化环境记忆文档
│  ├─ windows11_python_uv_environment_memory_clean.md  # Python & uv 规范
│  ├─ windows11_git_vscode_environment_memory_clean.md# Git & VS Code 规范
│  ├─ windows11_nodejs_npm_environment_memory_clean.md# Node.js & npm 规范
│  ├─ windows11_rust_environment_memory_clean.md      # Rust、Cargo、rustup 与 MSVC 规范
│  ├─ windows11_network_proxy_environment.md          # 网络代理 & TUN 模式规范
│  └─ knowledge/                                       # 扩展知识库指南
│     └─ v2rayN_浏览器强制代理配置指南.md                # 浏览器独立代理防 AI 检测指南
├─ .agents/
│  ├─ AGENTS.md                                        # Agent 系统行为准则与环境审计规范
│  └─ skills/
│     ├─ windows_dev_env_audit_skill/                  # 环境审计 Agent Skill 模块（含全局提示词自动生成）
│     └─ windows_new_device_env_bootstrap_skill/       # 全局新设备环境初始化 Skill 模块
└─ reports/                                            # 审计产生的无损对比报告 (Markdown & JSON)
```

---

## 💡 扩展知识库 (Knowledge Base)

* 📄 [v2rayN 浏览器强制代理配置指南](file:///D:/local-dev-env-docs/docs/knowledge/v2rayN_浏览器强制代理配置指南.md)
  > 记录在 TUN 模式下针对特定浏览器进程强制走全局代理（解决多出口国家不一致、降低 AI 网页检测风险）的配置步骤与排障指南。

---

## 🔒 核心安全准则 (Safety Rules)

在进行任何审计或交互时，必须严格恪守以下红线：

- [x] **严禁重装软件**：未经用户显式要求，绝不建议重装 Python、uv、Git、Node.js、VS Code、Rust、Visual Studio Build Tools 或 v2rayN。
- [x] **严禁自动写系统变量**：绝不自动修改系统 `PATH`、环境变量、npm prefix、uv 目录。
- [x] **严禁写死全局代理**：绝不给 Git、npm、pip、uv 或 Cargo 写入全局代理或镜像参数（优先使用临时 PowerShell 环境变量）。
- [x] **禁止敏感/动态污染**：绝不将公网 IP、节点出口名称、实时流量或临时连接数写入长期记忆文档。
