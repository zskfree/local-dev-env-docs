---
name: windows-dev-env-audit
description: 用于审计已被记录的 Windows 11 本地开发环境，自动核查真实 Python/uv、Git/VS Code、Node/npm 及网络代理配置与记忆文档的一致性，在不修改系统设置的前提下补丁同步 Markdown 文档。
---

# Windows 11 开发环境无损审计技能 (Windows Dev Env Audit Skill)

## 技能定位与目的

本技能用于核查用户的 Windows 11 本地开发环境真实状态，是否与本项目 `docs/` 目录下存储的 Markdown 环境记忆文档保持一致。

本技能专用于**文档维护与无损核查**。当真实环境发生实效变更（如版本升级、路径调整）时增量同步 Markdown 文档，**绝对禁止自动修改**操作系统的 PATH、环境变量、软件安装或代理设置。

## 项目路径规范

默认项目根目录：
```text
D:\local-dev-env-docs
```

环境记忆文档目录：
```text
D:\local-dev-env-docs\docs
```

审计报告输出目录：
```text
D:\local-dev-env-docs\reports
```

技能根目录：
```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
```

核心记忆文档清单：
```text
docs\windows11_python_uv_environment_memory_clean.md
docs\windows11_git_vscode_environment_memory_clean.md
docs\windows11_nodejs_npm_environment_memory_clean.md
docs\windows11_network_proxy_environment.md
```

## 适用场景

当用户提出以下需求时触发本技能：
- 检查/核查本机开发环境配置
- 检查环境文档是否与真实系统一致
- 更新开发环境记忆文档
- 检查 Python / uv / Git / VS Code / Node / 网络代理 版本与配置
- 环境升级后自动同步记忆文档

## 核心法则

```text
1. 先运行审计脚本采集真实系统指标。
2. 将生成的审计报告与 docs/ 下的记忆文档进行对比。
3. 若真实环境产生实效变更，仅更新受影响的 Markdown 记忆文件。
4. 除非用户显式要求，否则绝不修改用户的系统配置。
```

## 审计工作流

### 1. 确认项目路径
使用以下默认路径：
```text
ProjectRoot = D:\local-dev-env-docs
DocsDir     = D:\local-dev-env-docs\docs
OutDir      = D:\local-dev-env-docs\reports
```
确认 `DocsDir` 中包含核心记忆文档。

### 2. 运行审计脚本
在 PowerShell 会话中运行：
```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

若无需检测线上网络连通性：
```powershell
.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity
```

脚本将自动生成：
```text
reports\windows_dev_env_audit_report.md
reports\windows_dev_env_audit_snapshot.json
```

### 3. 比对差异分析
将审计报告与 `docs/` 下的 Markdown 文档进行比对，对差异进行分类：

**重大实效差异（需要更新记忆文档）**：
```text
- 可执行文件路径改变
- PATH 或环境变量改变
- uv 管理目录改变
- npm prefix / cache 路径改变
- Git 全局配置（用户名/邮箱/默认分支/凭据助手）改变
- 代理端口或排障策略改变
- 项目建议存放目录改变
```

**常规变更（需要更新版本号/记录）**：
```text
- 软件版本号升级（如 VS Code 1.127 -> 1.129）
- 命令输出格式微调
- 工具次要小版本更新（行为与路径未变）
```

**动态扰动数据（忽略，切勿写入文档）**：
```text
- 代理当前连接的出口节点名称
- 当前公网 IP 地址
- 实时上传/下载流量及活跃连接数
- 节点订阅剩余流量
- 临时 PowerShell 变量 $env:HTTP_PROXY / HTTPS_PROXY 的值
```

### 4. 增量同步 Markdown 文档
当确认存在真实有效的变更时：
1. 仅修改 `docs/` 下受影响的 Markdown 文件。
2. 保持文档精炼简洁。
3. 更新文件的“最近核查”时间戳。
4. 更新快速判断摘要区。
5. 严禁改写或重写无关章节。
6. 严禁自动修改系统设置。

### 5. 汇报审计结果
最终向用户汇报的内容应包含：
```text
- 审计脚本是否执行成功
- 生成的报告文件路径
- 已核查的记忆文档列表
- 完全一致的配置项
- 产生变更的配置项
- 已更新的 Markdown 文档
- 是否需要用户手动确认的疑难项
```

## 审计指标范围

### Python / uv
审计指令：
```powershell
python --version
where.exe python
py -3.12 --version
python -m pip --version
uv --version
where.exe uv
where.exe uvx
where.exe uvw
uv cache dir
uv python dir
uv python dir --bin
uv tool dir
uv tool dir --bin
```
检查环境变量：
```powershell
$env:UV_INSTALL_DIR
$env:UV_CACHE_DIR
$env:UV_PYTHON_INSTALL_DIR
$env:UV_PYTHON_BIN_DIR
$env:UV_TOOL_DIR
$env:UV_TOOL_BIN_DIR
```
预期规范：
```text
Python / uv 项目：D:\python\projects
每个 uv 项目使用独立的局部 .venv
```

### Git / VS Code
审计指令：
```powershell
git --version
where.exe git
git config --global --list
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global credential.helper
git config --global core.editor
code --version
where.exe code
```
预期规范：
```text
Git 安装目录：D:\git\Git
默认分支：main
凭据助手：manager (GCM)
VS Code CLI：code 命令可用
```

### Node.js / npm
审计指令：
```powershell
node -v
where.exe node
npm -v
where.exe npm
npx -v
where.exe npx
npm config get prefix
npm config get cache
npm config get registry
npm config get proxy
npm config get https-proxy
```
预期规范：
```text
Node.js / 前端项目：D:\nodejs\projects
npm 全局包目录：D:\nodejs\npm-global
npm 缓存目录：D:\nodejs\npm-cache
```

### 网络 / 代理
审计检查：
```powershell
Test-Path "E:\App\clash\v2rayN-windows-64\v2rayN.exe"
Test-Path "E:\App\clash\v2rayN-windows-64\bin\xray\xray.exe"
Test-Path "E:\App\clash\v2rayN-windows-64\bin\mihomo\mihomo.exe"
Test-Path "E:\App\clash\v2rayN-windows-64\bin\sing_box\sing-box.exe"
Test-Path "E:\App\clash\v2rayN-windows-64\guiConfigs"
Test-Path "E:\App\clash\v2rayN-windows-64\guiLogs"
Get-Process | Where-Object { $_.ProcessName -match "v2rayN|xray|mihomo|sing-box|clash|verge" }
```
连通性测试：
```powershell
git ls-remote https://github.com/git/git.git HEAD
npm view react version
uv python list
python -m pip index versions pandas
```
预期网络规范：
```text
主要依靠 v2rayN TUN（虚拟网卡）模式。
本地入站端口：10808。
默认切勿给 Git、npm、pip 或 uv 写入全局代理。
排障优先使用当前 PowerShell 临时 HTTP_PROXY / HTTPS_PROXY 变量。
```

## 安全红线

审计过程中**绝对禁止**进行以下操作：
```text
- 重装 Python, uv, Git, Node.js, VS Code 或 v2rayN
- 自动修改系统 PATH
- 自动修改环境变量
- 自动修改 npm prefix / cache
- 自动修改 uv 管理目录
- 自动给 Git/npm/pip/uv 写入全局代理
- 删除任何项目文件夹
- 运行破坏性清理指令
```

本技能只负责更新 Markdown 记忆文档，除非用户明确要求系统级改动。
