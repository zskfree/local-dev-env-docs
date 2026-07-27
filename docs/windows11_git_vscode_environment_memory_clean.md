# Windows 11 Git / VS Code 环境记忆文档

> 记录日期：2026-05-27  
> 最近核查：2026-07-27 09:53  
> 适用对象：后续大模型、开发工具、本人排查环境问题时读取。  
> 读取场景：涉及 Git、GitHub、Git 凭据、Git 代理、默认分支、VS Code 编辑器、Python/Node 项目的版本管理时，优先读取本文件。

---

## 0. 给后续大模型的判断口径

```text
该环境已经配置成功，不要默认建议重装 Git。
Git for Windows 安装在 D 盘。
Git 全局用户名、邮箱、默认分支、凭据管理器、VS Code 编辑器已经配置。
VS Code 的 code 命令可用。
当前 Git 没有写入全局代理；GitHub 网络问题应先测试，再临时代理。
```

---

## 1. 核心结论

```text
系统：Windows 11
Shell：PowerShell

Git 安装目录：D:\git\Git
Git 命令路径：D:\git\Git\cmd\git.exe
Git 版本：git version 2.54.0.windows.1

Git 全局用户名：zskksz
Git 全局邮箱：m13263474893@gmail.com
Git 默认分支名：main
Git 凭据管理器：Git Credential Manager
Git 默认编辑器：VS Code

VS Code 路径：D:\vscode\Microsoft VS Code\bin\code
VS Code 命令行：可用
VS Code 版本：1.129.0 x64
```

---

## 2. Git 安装与路径验证

验证命令：

```powershell
git --version
where.exe git
```

当前预期：

```text
git --version -> git version 2.54.0.windows.1
where.exe git -> D:\git\Git\cmd\git.exe
```

判断：

```text
当前系统 PATH 识别到的是 D 盘 Git for Windows。
不要建议改回 C 盘默认路径。
```

---

## 3. Git 全局配置

查看命令：

```powershell
git config --global --list
```

当前配置摘要：

```text
core.editor="D:\vscode\Microsoft VS Code\bin\code" --wait
user.name=zskksz
user.email=m13263474893@gmail.com
init.defaultbranch=main
credential.helper=manager
safe.directory=D:/python/projects/Minimalist New Tab
safe.directory=D:/nodejs/projects/Minimalist New Tab
```

对应含义：

```text
user.name / user.email：后续 git commit 默认身份。
init.defaultbranch=main：git init 默认创建 main 分支。
credential.helper=manager：使用 Git Credential Manager 保存 GitHub 等平台登录凭据。
core.editor=VS Code --wait：Git 需要编辑提交信息时打开 VS Code。
safe.directory：当前已信任 D:/python/projects/Minimalist New Tab 和 D:/nodejs/projects/Minimalist New Tab 这两个仓库路径。
```

除非用户主动要求修改，否则不要重复配置。

---

## 4. GitHub 凭据与首次连接

当前凭据管理：

```text
credential.helper=manager
```

判断口径：

```text
第一次 push / pull / clone 私有仓库时，可能弹出 GitHub 登录窗口。
登录成功后，凭据会被 Git Credential Manager 保存。
后续通常不需要反复输入账号密码。
```

GitHub 读取测试：

```powershell
git ls-remote https://github.com/git/git.git
```

成功特征：

```text
输出大量 refs 和 commit hash。
```

失败后再按网络 / 代理部分排查。

---

## 5. VS Code 与 Git

VS Code 命令验证：

```powershell
code --version
```

当前预期：

```text
1.129.0
125df4672b8a6a34975303c6b0baa124e560a4f7
x64
```

常用命令：

```powershell
code .
code D:\python\projects
code D:\nodejs\projects
```

Git 编辑器判断：

```text
Git 已配置 VS Code 为默认编辑器。
执行 git commit 且没有 -m 参数时，Git 会打开 VS Code 编辑提交信息。
```

---

## 6. 与 Python / uv 项目配合

Python 项目默认位置：

```text
D:\python\projects
```

典型流程：

```powershell
cd D:\python\projects
uv init myproject
cd myproject
git init
git add .
git commit -m "Initial commit"
```

连接 GitHub 远程仓库：

```powershell
git remote add origin https://github.com/<你的GitHub用户名>/<仓库名>.git
git push -u origin main
```

判断口径：

```text
默认分支已经是 main。
第一次 push 需要登录时，依赖 Git Credential Manager。
```

---

## 7. 与 Node.js / 前端项目配合

Node.js / 前端项目默认位置：

```text
D:\nodejs\projects
```

典型流程：

```powershell
cd D:\nodejs\projects
mkdir myproject
cd myproject
git init
npm init -y
git add .
git commit -m "Initial commit"
```

判断口径：

```text
Git 可直接用于 Node.js / 前端项目。
项目目录按主语言选择，不要求所有项目都放同一根目录。
```

---

## 8. 常用 Git 命令

```powershell
# 版本和路径
git --version
where.exe git

# 配置
git config --global --list
git config --global user.name
git config --global user.email
git config --global init.defaultBranch
git config --global credential.helper

# 仓库基础
git init
git status
git add .
git commit -m "commit message"

# 远程仓库
git remote add origin https://github.com/<用户名>/<仓库名>.git
git push -u origin main
git pull
git clone https://github.com/<用户名>/<仓库名>.git
```

---

## 9. 不建议操作

```text
不要建议用户重装 Git。
不要建议用户改回 C 盘安装。
不要重复建议配置用户名和邮箱，除非用户主动要求修改。
不要默认把默认分支改成 master。
不要默认写入 Git 全局代理。
不要把 GitHub 网络失败直接等同于 Git 安装失败。
```

---

## 共用网络 / v2rayN 规则（适用于 Python、Node、Git）

> 该小节可在三份环境文档中共用。后续模型处理网络问题时，应优先遵循这里的顺序，不要一上来写入全局代理。

已知网络背景：

```text
用户网络环境：中国大陆
代理工具：v2rayN（已替代 Clash Verge）
内核：Xray 26.6.1
虚拟网卡 / TUN 模式：已开启
系统代理：关闭（一般不同时开启 TUN 模式和系统代理）
代理端口：10808
链式代理：有时开启，有时不开启（用户按需切换）
PowerShell 临时代理格式：支持复制环境变量
```

默认判断：

```text
1. 目前主要依靠 v2rayN 的 TUN 模式接管系统及命令行网络请求，一般不同时开启系统代理。
2. Python / uv / pip、Node / npm / npx、Git、VS Code 的网络请求通常被 TUN 规则接管。
3. 当前不建议默认写入任何工具的全局代理配置。
4. 写死全局代理后，如果 v2rayN 未开启，相关工具可能反而无法联网。
```

推荐排查顺序：

```powershell
# 1. 先直接测试目标工具是否能联网
# 2. 如果失败，再仅对当前 PowerShell 窗口设置临时代理
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"

# 3. 重试对应工具命令
# 4. 只有长期失败时，才考虑写入工具级全局代理
```

操作原则：

```text
优先级 1：依赖 v2rayN 虚拟网卡 / TUN 模式。
优先级 2：当前 PowerShell 临时代理 HTTP_PROXY / HTTPS_PROXY。
优先级 3：工具级全局代理配置，例如 npm config 或 git config。
优先级 4：如果使用了全局代理，必须同时给出取消代理命令。
```

Git 专用代理命令，仅在长期失败时使用：

```powershell
# 全局代理
git config --global http.proxy http://127.0.0.1:10808
git config --global https.proxy http://127.0.0.1:10808

# 取消全局代理
git config --global --unset http.proxy
git config --global --unset https.proxy

# 只给 GitHub 配代理
git config --global http.https://github.com.proxy http://127.0.0.1:10808

# 取消 GitHub 专用代理
git config --global --unset http.https://github.com.proxy
```

---

## 整体开发环境速览

```text
Windows 11
PowerShell

D:\python\python312              # Python 3.12.10 官方解释器
D:\python\uv\bin                 # uv / uvx / uvw
D:\python\uv\cache               # uv 缓存
D:\python\projects               # Python / uv 项目建议目录

D:\nodejs\nodejs                 # Node.js v24.16.0
D:\nodejs\npm-global             # npm 全局包目录
D:\nodejs\npm-cache              # npm 缓存目录
D:\nodejs\projects               # Node.js / 前端项目建议目录

D:\git\Git                       # Git for Windows
D:\vscode\Microsoft VS Code      # VS Code，code 命令可用
```

目录策略：

```text
1. 开发工具尽量集中在 D 盘。
2. Python 项目优先放 D:\python\projects。
3. Node.js / 前端项目优先放 D:\nodejs\projects。
4. 混合项目按主语言选择目录；不建议为了目录统一而重装工具。
```

---

## 10. 后续大模型操作原则

```text
1. 新建仓库默认使用 main 分支。
2. GitHub 登录优先依赖 Git Credential Manager。
3. GitHub 连接失败时，先运行 git ls-remote 测试。
4. 如果需要代理，先使用当前 PowerShell 临时代理。
5. 只有 GitHub 长期不稳定时，才建议写入 Git 全局代理或 GitHub 专用代理。
6. 与 Python / uv 项目结合时，项目优先放 D:\python\projects。
7. 与 Node.js 项目结合时，项目优先放 D:\nodejs\projects。
```
