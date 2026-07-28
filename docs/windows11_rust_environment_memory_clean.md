# Windows 11 Rust / Cargo / MSVC 环境记忆文档

> 记录日期：2026-07-28  
> 最近核查：2026-07-28  
> 适用对象：后续大模型、开发工具、本人排查 Rust 环境问题时读取。  
> 读取场景：涉及 Rust、Cargo、rustup、rustfmt、Clippy、rust-analyzer、MSVC、Windows SDK、Rust 项目目录或 crates.io 网络问题时，优先读取本文件。

---

## 0. 给后续大模型的判断口径

```text
该机 Rust 工具链当前可用，不要默认建议重装 Rust、Visual Studio Build Tools 或 Windows SDK。
Rust、Cargo 与 rustup 统一位于 D:\rust，Rust 项目统一放在 D:\rust\projects。
Windows 默认使用 stable-x86_64-pc-windows-msvc 工具链。
审计和排障默认只读，不自动修改 PATH、CARGO_HOME、RUSTUP_HOME 或 Cargo 镜像配置。
```

---

## 1. 核心结论

```text
系统：Windows 11
Shell：PowerShell

rustc：1.97.1 (8bab26f4f 2026-07-14)
Cargo：1.97.1 (c980f4866 2026-06-30)
rustup：1.29.0 (28d1352db 2026-03-05)

rustc：D:\rust\cargo\bin\rustc.exe
cargo：D:\rust\cargo\bin\cargo.exe
rustup：D:\rust\cargo\bin\rustup.exe

Cargo 目录：D:\rust\cargo
rustup 目录：D:\rust\rustup
Rust 项目目录：D:\rust\projects

默认主机：x86_64-pc-windows-msvc
默认工具链：stable-x86_64-pc-windows-msvc
已安装目标：x86_64-pc-windows-msvc

Visual Studio Build Tools：D:\vs\BuildTools
Visual Studio 安装版本：18.8.12021.73
Windows SDK：10.0.26100.0
```

---

## 2. 目录结构

```text
D:\rust\
├─ cargo\                  # CARGO_HOME；bin、registry、git 缓存等
│  └─ bin\                 # rustc、cargo、rustup 等命令入口
├─ rustup\                 # RUSTUP_HOME；工具链、标准库与组件
└─ projects\               # Rust 项目统一目录

D:\vs\
├─ BuildTools\             # Visual Studio Build Tools / MSVC
├─ Packages\               # Visual Studio 安装包缓存
└─ Shared\                 # Visual Studio 共享组件
```

---

## 3. 环境变量与 PATH 状态

当前 Codex / PowerShell 进程中：

```text
CARGO_HOME=D:\rust\cargo
RUSTUP_HOME=D:\rust\rustup
PATH 可解析 D:\rust\cargo\bin 下的 rustc、cargo、rustup
```

2026-07-28 只读核查时，用户级和机器级持久环境变量均未检测到：

```text
User CARGO_HOME=<empty>
User RUSTUP_HOME=<empty>
Machine CARGO_HOME=<empty>
Machine RUSTUP_HOME=<empty>
User/Machine PATH 中未检测到 Rust/Cargo 条目
```

判断口径：

```text
当前进程中的 Rust 命令可正常使用，但不能仅凭当前进程状态断言新开的普通终端也一定继承相同配置。
排障时先在新 PowerShell 中重新运行本文件第 6 节命令。
未经用户明确授权，不自动写入用户级环境变量或 PATH。
```

---

## 4. rustup 工具链与组件

已安装组件：

```text
cargo-x86_64-pc-windows-msvc
clippy-x86_64-pc-windows-msvc
rust-analyzer-x86_64-pc-windows-msvc
rust-docs-x86_64-pc-windows-msvc
rust-src
rust-std-x86_64-pc-windows-msvc
rustc-x86_64-pc-windows-msvc
rustfmt-x86_64-pc-windows-msvc
```

组件版本摘要：

```text
rustfmt 1.9.0-stable (8bab26f4f6 2026-07-14)
clippy 0.1.97 (8bab26f4f6 2026-07-14)
```

补齐缺少组件时使用：

```powershell
rustup component add rustfmt clippy rust-src rust-analyzer
```

---

## 5. MSVC 与 Windows SDK

Rust 默认目标 `x86_64-pc-windows-msvc` 依赖 MSVC 链接器与 Windows SDK。当前已通过 `vswhere.exe` 检测到：

```text
安装路径：D:\vs\BuildTools
安装版本：18.8.12021.73
Windows SDK：10.0.26100.0
```

只读验证：

```powershell
& "C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe" `
  -products * `
  -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
  -property installationPath

Get-ChildItem "C:\Program Files (x86)\Windows Kits\10\Lib" -Directory
```

`cl.exe` 与 `link.exe` 通常只在 Developer PowerShell 或已初始化的 MSVC 会话中直接可见；普通 PowerShell 中找不到它们，不等同于 Build Tools 未安装。

---

## 6. 验证命令

```powershell
$env:CARGO_HOME
$env:RUSTUP_HOME

rustc --version
where.exe rustc
cargo --version
where.exe cargo
rustup --version
where.exe rustup

rustup show
rustup component list --installed
rustup target list --installed
cargo fmt --version
cargo clippy --version
```

如需验证完整编译链，优先在临时测试目录或明确的 Rust 项目中运行：

```powershell
cargo check
cargo test
cargo clippy --all-targets --all-features
cargo fmt --all -- --check
cargo build --release
```

---

## 7. 项目管理规则

新建项目：

```powershell
cd D:\rust\projects
cargo new myproject --bin
cd myproject
cargo run
```

日常命令：

```powershell
cargo check
cargo test
cargo clippy
cargo fmt
cargo run
cargo build --release
cargo add <包名>
cargo update
```

规则：

```text
所有新 Rust 项目优先放在 D:\rust\projects。
提交前优先运行 cargo fmt --all -- --check、cargo clippy 与 cargo test。
不要对所有项目套用统一的 release 体积优化；按项目性能、体积和调试需求决定 Cargo.toml 配置。
不要默认运行 cargo clean；它会删除当前项目可复用的 target 构建产物。
```

---

## 8. VS Code 配置口径

推荐扩展：

```text
rust-analyzer（必需）
Even Better TOML（推荐）
CodeLLDB（需要调试时安装）
Error Lens（可选）
```

推荐工作区配置：

```json
{
  "rust-analyzer.check.command": "clippy",
  "rust-analyzer.cargo.target": "x86_64-pc-windows-msvc",
  "editor.formatOnSave": true,
  "[rust]": {
    "editor.defaultFormatter": "rust-lang.rust-analyzer",
    "editor.tabSize": 4
  },
  "files.watcherExclude": {
    "**/target/**": true
  }
}
```

---

## 9. 网络与 crates.io

默认依赖 v2rayN TUN 模式，不写入 Cargo 全局代理或镜像。先直接测试：

```powershell
cargo search serde --limit 1
cargo fetch
```

若当前网络请求失败，只在当前 PowerShell 会话临时设置代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"
```

只有在官方源长期不可用且用户明确要求时，才考虑项目级或用户级 Cargo 镜像；必须同时说明配置位置、影响范围与还原方法。

---

## 10. 安装或迁移时的安全边界

```text
不要为了“重新安装”而自动删除 %USERPROFILE%\.cargo 或 %USERPROFILE%\.rustup。
不要自动修改用户级或机器级 PATH、CARGO_HOME、RUSTUP_HOME。
不要自动重装 Visual Studio Build Tools 或 Windows SDK。
不要把参考文档中的示例版本、下载路径或磁盘占用当成当前机器事实。
如需迁移或重装，先备份并核对现有工具链、缓存、凭据与项目，再由用户确认变更方案。
```

---

## 11. 后续大模型操作原则

```text
1. 先读取本文件并运行只读检查，再判断是否存在真实差异。
2. Rust 项目优先使用 rustup + Cargo，不手工替换工具链文件。
3. Windows 桌面程序默认按 MSVC 工具链排障。
4. 网络失败先测试 TUN，再使用当前 PowerShell 临时代理，不写死 Cargo 全局配置。
5. 版本、组件、目标、MSVC 路径或环境变量发生变化时，只增量更新本文件。
```
