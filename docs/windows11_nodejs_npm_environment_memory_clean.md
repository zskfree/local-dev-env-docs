# Windows 11 Node.js / npm 环境记忆文档

> 记录日期：2026-05-27  
> 最近核查：2026-07-27 09:43  
> 适用对象：后续大模型、开发工具、本人排查环境问题时读取。  
> 读取场景：涉及 Node.js、npm、npx、npm 全局工具、npm cache、前端项目、npm registry、PowerShell 执行策略或 Node 网络问题时，优先读取本文件。

---

## 0. 给后续大模型的判断口径

```text
该环境已经配置成功，不要默认建议重装 Node.js。
Node.js 安装在 D 盘，不走 C 盘默认路径。
npm / npx 可用。
npm 全局包目录和缓存目录已经迁移到 D 盘。
npm 当前优先使用官方源；只有慢或失败时才临时指定国内源。
```

---

## 1. 核心结论

```text
系统：Windows 11
Shell：PowerShell

Node.js 版本：v24.16.0
Node.js 安装目录：D:\nodejs\nodejs
Node.js 可执行文件：D:\nodejs\nodejs\node.exe

npm 版本：11.13.0
npx 版本：11.13.0

npm / npx 命令入口目录：D:\nodejs\nodejs
npm 全局包目录：D:\nodejs\npm-global
npm 缓存目录：D:\nodejs\npm-cache
Node.js / 前端项目建议目录：D:\nodejs\projects
```

---

## 2. 目录结构

```text
D:\nodejs\
├─ nodejs\          # Node.js 主程序目录，包含 node/npm/npx
├─ npm-global\      # npm install -g 安装的全局工具
├─ npm-cache\       # npm 下载与构建缓存
└─ projects\        # Node.js / 前端项目建议目录
```

---

## 3. PATH 配置口径

PATH 应包含：

```text
D:\nodejs\nodejs
D:\nodejs\npm-global
```

用途：

```text
D:\nodejs\nodejs       # 识别 node、npm、npx
D:\nodejs\npm-global  # 识别 npm install -g 安装的全局命令
```

验证命令：

```powershell
where.exe node
where.exe npm
where.exe npx
```

当前预期摘要：

```text
where.exe node -> D:\nodejs\nodejs\node.exe

where.exe npm  -> D:\nodejs\nodejs\npm
                  D:\nodejs\nodejs\npm.cmd

where.exe npx  -> D:\nodejs\nodejs\npx
                  D:\nodejs\nodejs\npx.cmd
```

---

## 4. npm 配置

查看版本：

```powershell
node -v
npm -v
npx -v
```

当前预期：

```text
node -v -> v24.16.0
npm -v  -> 11.13.0
npx -v  -> 11.13.0
```

查看 npm 目录：

```powershell
npm config get prefix
npm config get cache
```

当前预期：

```text
npm prefix -> D:\nodejs\npm-global
npm cache  -> D:\nodejs\npm-cache
```

含义：

```text
npm install -g 安装的全局工具进入 D:\nodejs\npm-global。
npm 下载和构建缓存进入 D:\nodejs\npm-cache。
```

---

## 5. 已验证全局安装测试

测试命令：

```powershell
npm install -g cowsay
where.exe cowsay
```

测试结果：

```text
npm install -g cowsay -> added 41 packages in 7s
where.exe cowsay      -> D:\nodejs\npm-global\cowsay
                         D:\nodejs\npm-global\cowsay.cmd
```

判断：

```text
npm 全局安装功能正常。
npm 全局工具已经安装到 D:\nodejs\npm-global。
```

测试包可删除：

```powershell
npm uninstall -g cowsay
```

---

## 6. 旧 C 盘 npm 缓存与旧全局目录

已清理过的旧 npm 缓存：

```text
C:\Users\zsk\AppData\Local\npm-cache
```

已执行过：

```powershell
Remove-Item -Recurse -Force "$env:LOCALAPPDATA\npm-cache" -ErrorAction SilentlyContinue
```

迁移前旧 npm 全局目录：

```text
C:\Users\zsk\AppData\Roaming\npm
```

处理原则：

```text
不要默认删除旧 npm 全局目录。
只有确认里面没有仍需保留的旧全局工具后，再考虑清理。
```

---

## 7. npm registry 策略

当前建议：

```text
优先保持 npm 官方源。
原因：官方源兼容性最好，版本最新；当前 npm 全局安装测试已成功。
```

查看当前源：

```powershell
npm config get registry
```

官方默认源：

```text
https://registry.npmjs.org/
```

单次临时使用国内源：

```powershell
npm install 包名 --registry=https://registry.npmmirror.com
```

长期改为国内源：

```powershell
npm config set registry https://registry.npmmirror.com
```

恢复官方源：

```powershell
npm config set registry https://registry.npmjs.org/
```

判断口径：

```text
偶尔慢：使用单次 --registry。
长期慢或长期失败：再考虑 npm config set registry。
不要默认把 registry 改成国内源。
```

---

## 8. PowerShell 执行策略问题

曾出现过的问题：

```text
无法加载文件 D:\nodejs\nodejs\npm.ps1，因为在此系统上禁止运行脚本。
无法加载文件 D:\nodejs\nodejs\npx.ps1，因为在此系统上禁止运行脚本。
```

当前状态：

```text
npm -v 和 npx -v 已能在 PowerShell 中正常运行。
```

未来如果复现，优先处理：

```powershell
npm.cmd -v
npx.cmd -v
```

用户级修复方式：

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

判断口径：

```text
该命令只修改当前用户执行策略。
不要建议使用不必要的系统级执行策略修改。
```

---

## 9. Corepack / pnpm / Yarn

可检查：

```powershell
corepack --version
```

如项目需要再启用：

```powershell
corepack enable
pnpm -v
yarn -v
```

当前判断：

```text
如果用户目前只使用 npm，不必主动配置 pnpm 或 Yarn。
做 Vite、Vue、React、Next.js 等项目时，再按项目要求启用。
```

---

## 10. 常用命令

```powershell
# 版本与路径
node -v
npm -v
npx -v
where.exe node
where.exe npm
where.exe npx

# npm 目录
npm config get prefix
npm config get cache
npm config get registry

# 项目依赖
npm install
npm install 包名
npm install -D 包名

# 全局工具
npm install -g 包名
npm uninstall -g 包名
```

---

## 11. 不建议操作

```text
不要建议用户重装 Node.js。
不要建议用户改回 C 盘安装。
不要建议把 npm prefix/cache 放回 C 盘。
不要默认修改 npm registry 为国内源。
不要默认写入 npm 全局代理。
不要默认启用 pnpm/Yarn，除非项目需要。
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

npm 专用代理命令，仅在长期失败时使用：

```powershell
npm config set proxy http://127.0.0.1:10808
npm config set https-proxy http://127.0.0.1:10808

npm config delete proxy
npm config delete https-proxy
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

## 12. 后续大模型操作原则

```text
1. 安装全局 Node 工具时，直接使用 npm install -g，目标目录为 D:\nodejs\npm-global。
2. 排查 npm 空间占用时，优先检查 D:\nodejs\npm-cache 和 D:\nodejs\npm-global。
3. npm 慢时，优先建议单次 --registry=https://registry.npmmirror.com。
4. npm 无法联网时，先按共用网络 / v2rayN 规则使用临时代理，不要直接写入 npm 全局代理。
5. PowerShell 脚本策略问题复现时，先用 npm.cmd / npx.cmd 临时绕过，再考虑 CurrentUser RemoteSigned。
```
