---
name: windows-new-device-env-bootstrap
description: 用于在一台全新或未建立文档的 Windows 11 开发设备上自动侦测 Python/uv、Git/VS Code、Node/npm、Rust/Cargo/MSVC 及网络代理配置，并在不改动系统的前提下生成初始环境记忆 Markdown 草稿文档。
---

# Windows 新设备环境初始化引导技能 (Windows New Device Environment Bootstrap Skill)

## 技能定位与目的

本技能用于在新的或尚未建立环境记忆文档的 Windows 11 设备上，自动侦测系统真实的开发环境配置，并自动生成初始环境报告与 Markdown 记忆文档草稿。

本技能**先探测、后生成草稿**，在任何情况下都**绝不自动修改**设备的操作系统设置。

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
D:\local-dev-env-docs\.agents\skills\windows_new_device_env_bootstrap_skill
```

生成的草稿文档保存目录：
```text
D:\local-dev-env-docs\reports\new_device_env_bootstrap\generated_docs
```

## 适用场景

当用户提出以下需求时触发本技能：
- 为新 Windows 设备建立开发环境记忆文档
- 在一台未记录的机器上自动侦测本地开发环境配置
- 生成 Python/uv、Git/VS Code、Node/npm、Rust/Cargo/MSVC 或网络代理的初始基线文档
- 为未来的无损审计提供初始 Baseline 记忆文档
- Bootstrap 初始化本地开发环境文档

> 💡 **提示**：如果是对已经建立文档的设备进行核查更新，请使用 `windows_dev_env_audit_skill` 技能。

## 核心法则

```text
1. 先侦测收集真实指标。
2. 再在 reports 目录下生成初始文档草稿。
3. 绝不修改机器系统设置。
```

默认生成的草稿存放在 `reports\new_device_env_bootstrap` 中。未经用户显式要求与审核，**切勿直接覆盖** `docs/` 下的已有文件。

## 初始化引导工作流

### 1. 确认项目路径
使用以下默认路径：
```text
ProjectRoot = D:\local-dev-env-docs
DocsDir     = D:\local-dev-env-docs\docs
OutDir      = D:\local-dev-env-docs\reports
```
若项目根目录不可用，停止并请求用户提供正确的项目目录。

### 2. 运行侦测脚本
在 PowerShell 中运行：
```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

若跳过线上网络连通性测试：
```powershell
.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity
```

脚本将生成：
```text
reports\new_device_env_bootstrap\windows_new_device_env_bootstrap_report.md
reports\new_device_env_bootstrap\windows_new_device_env_bootstrap_snapshot.json
reports\new_device_env_bootstrap\generated_docs\windows11_python_uv_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_git_vscode_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_nodejs_npm_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_rust_environment_memory_clean.md
reports\new_device_env_bootstrap\generated_docs\windows11_network_proxy_environment.md
```

### 3. 审核生成的草稿
在将草稿复制到 `docs/` 之前，先审查生成的内容。

**需要记录的静态稳定指标**：
```text
- 可执行文件路径
- 已安装的版本号
- 包管理器目录 (npm prefix/cache, uv cache/python/tools)
- Rust 工具链、组件、目标平台、MSVC Build Tools 与 Windows SDK
- PATH 中与开发工具有关的条目
- 项目约定放置目录
- Git 全局身份配置与凭据助手设置
- v2rayN 安装目录、配置路径与日志路径
- 代理策略与本地入站端口
```

**避免作为长期记忆记录的动态指标**：
```text
- 当前公网 IP 地址
- 代理当前选中的节点名称
- 实时上传/下载流量与活跃连接
- 临时 PowerShell 变量 HTTP_PROXY / HTTPS_PROXY 的值
- 因临时网络波动导致的单次命令失败信息
```

### 4. 按需提优草稿至 docs 目录
默认不自动覆盖现有 `docs` 文件。

当用户显式要求将生成的草稿写入 `docs` 时，运行：
```powershell
.\.agents\skills\windows_new_device_env_bootstrap_skill\scripts\bootstrap_windows_new_device_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports" `
  -SkipConnectivity `
  -WriteDocs
```

若 `docs` 中已有文件且用户明确同意覆盖，可附加 `-ForceWriteDocs` 参数。

### 5. 汇报结果给用户
最终输出应包含：
```text
- 侦测脚本是否运行成功
- 生成的报告与草稿文档列表
- 草稿是否已升级写入 docs 目录
- 需用户确认的疑难/不确定配置
- 明确告知未修改任何系统设置
```

## 侦测覆盖范围

初始化引导脚本自动探查：
```text
- Windows 版本、PowerShell 版本、用户 Profile、机器名
- 磁盘盘符及常见项目目录
- Python、py 启动器、pip、uv、uvx、uvw
- uv 的 cache, python, tool, bin 目录
- Git、Git 全局配置、Git Credential Manager 设置
- VS Code CLI 命令
- Node.js、npm、npx
- npm 的 prefix, cache, registry, proxy, https-proxy
- Rust、Cargo、rustup、已安装组件与目标平台
- CARGO_HOME、RUSTUP_HOME、MSVC Build Tools 与 Windows SDK
- v2rayN 常用安装路径、配置文件与日志路径
- v2rayN / xray / mihomo / sing-box 相关进程
- 系统代理与代理环境变量
- 可选的 GitHub、npm、uv、pip、crates.io 线上连通性测试
```

## 安全红线

初始化引导过程中**绝对禁止**进行以下操作：
```text
- 安装或重装 Python、uv、Git、Node.js、VS Code、Rust、Visual Studio Build Tools 或 v2rayN
- 自动修改系统 PATH
- 自动修改环境变量
- 自动修改 npm prefix / cache
- 自动修改 uv 目录
- 自动写入 Git/npm/pip/uv/Cargo 全局代理或镜像
- 删除任何项目文件夹
- 运行破坏性清理指令
- 未经许可擅自覆盖 docs/ 下的现有文件
```

本技能只负责生成 Markdown 记忆草稿文档，除非用户明确授权改动系统。
