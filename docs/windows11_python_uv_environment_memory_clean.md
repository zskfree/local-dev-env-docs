# Windows 11 Python / uv 环境记忆文档

> 记录日期：2026-05-27  
> 最近核查：2026-07-27 09:43  
> 适用对象：后续大模型、开发工具、本人排查环境问题时读取。  
> 读取场景：涉及 Python、pip、uv、uvx、虚拟环境、Python 项目目录、VS Code Python 解释器、Python 依赖安装或缓存清理时，优先读取本文件。

---

## 0. 给后续大模型的判断口径

```text
该环境已经配置成功，不要默认建议重装 Python 或 uv。
用户采用 D 盘集中式开发环境。
Python 主解释器是官方 Python 3.12.10。
项目依赖管理优先使用 uv，而不是全局 pip install。
每个项目应使用项目目录下的 .venv。
```

---

## 1. 核心结论

```text
系统：Windows 11
Shell：PowerShell

Python 版本：Python 3.12.10
Python 安装目录：D:\python\python312
Python 主解释器：D:\python\python312\python.exe

pip 版本：25.0.1
pip 所属解释器：D:\python\python312\python.exe

uv 版本：0.11.16
uv 安装目录：D:\python\uv\bin
uv.exe：D:\python\uv\bin\uv.exe
uvx.exe：D:\python\uv\bin\uvx.exe
uvw.exe：D:\python\uv\bin\uvw.exe

uv 缓存目录：D:\python\uv\cache
uv 管理 Python 目录：D:\python\uv\python
uv 管理 Python 可执行入口目录：D:\python\uv\python-bin
uv tool 环境目录：D:\python\uv\tools
uv tool 命令入口目录：D:\python\uv\tools-bin

Python / uv 项目建议目录：D:\python\projects
```

---

## 2. 目录结构

```text
D:\python\
├─ python312\              # 官方 Python 3.12.10 安装目录
├─ uv\
│  ├─ bin\                 # uv.exe / uvx.exe / uvw.exe
│  ├─ cache\               # uv 依赖缓存目录
│  ├─ python\              # uv 自行安装和管理的 Python
│  ├─ python-bin\          # uv 管理 Python 的命令入口
│  ├─ tools\               # uv tool install 工具环境
│  └─ tools-bin\           # uv tool 命令入口
└─ projects\               # Python / uv 项目统一目录
```

---

## 3. 当前环境变量与 PATH

uv 相关用户环境变量：

```text
UV_INSTALL_DIR=D:\python\uv\bin
UV_CACHE_DIR=D:\python\uv\cache
UV_PYTHON_INSTALL_DIR=D:\python\uv\python
UV_PYTHON_BIN_DIR=D:\python\uv\python-bin
UV_TOOL_DIR=D:\python\uv\tools
UV_TOOL_BIN_DIR=D:\python\uv\tools-bin
```

PATH 至少应包含：

```text
D:\python\uv\bin
D:\python\uv\tools-bin
D:\python\uv\python-bin
```

其中最关键的是：

```text
D:\python\uv\bin
```

---

## 4. 验证命令

```powershell
python --version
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

当前预期结果摘要：

```text
python --version                 -> Python 3.12.10
py -3.12 --version               -> Python 3.12.10
python -m pip --version          -> pip 25.0.1 from D:\python\python312\Lib\site-packages\pip

where.exe uv                     -> D:\python\uv\bin\uv.exe
where.exe uvx                    -> D:\python\uv\bin\uvx.exe
where.exe uvw                    -> D:\python\uv\bin\uvw.exe

uv cache dir                     -> D:\python\uv\cache
uv python dir                    -> D:\python\uv\python
uv python dir --bin              -> D:\python\uv\python-bin
uv tool dir                      -> D:\python\uv\tools
uv tool dir --bin                -> D:\python\uv\tools-bin
```

---

## 5. 项目管理规则

推荐新建项目：

```powershell
cd D:\python\projects
uv init myproject
cd myproject
uv python pin 3.12
```

推荐添加依赖：

```powershell
uv add pandas numpy matplotlib scikit-learn
```

推荐运行项目：

```powershell
uv run python main.py
```

推荐同步项目环境：

```powershell
uv sync
```

推荐查看依赖：

```powershell
uv pip list
```

推荐删除依赖：

```powershell
uv remove 包名
```

项目虚拟环境规则：

```text
每个项目使用自己的 .venv。
示例：D:\python\projects\myproject\.venv
不要多个项目共用一个虚拟环境。
不要把日常项目依赖装进全局 Python。
```

---

## 6. 已验证测试项目

```text
测试项目路径：D:\python\projects\test-project
测试项目解释器：Python 3.12.10
虚拟环境位置：D:\python\projects\test-project\.venv
uv 创建虚拟环境时使用的解释器：D:\python\python312\python.exe
```

执行过的关键命令：

```powershell
cd D:\python\projects
uv init test-project
cd test-project
uv add pandas numpy matplotlib
uv run python --version
uv run python -c "import pandas as pd; print(pd.__version__)"
```

测试结果：

```text
uv run python --version -> Python 3.12.10
pandas 版本 -> 3.0.3
```

安装过的主要依赖版本：

```text
pandas==3.0.3
numpy==2.4.6
matplotlib==3.10.9
pillow==12.2.0
tzdata==2026.2
```

---

## 7. VS Code 配置口径

打开 Python / uv 项目后，VS Code 应选择项目虚拟环境解释器：

```text
D:\python\projects\项目名\.venv\Scripts\python.exe
```

不应优先选择全局解释器：

```text
D:\python\python312\python.exe
```

原因：

```text
uv add 安装的项目依赖在 .venv 中。
如果 VS Code 选择全局 Python，可能无法识别项目依赖。
```

---

## 8. 缓存与空间清理

查看 uv 缓存：

```powershell
uv cache dir
```

日常清理推荐：

```powershell
uv cache prune
```

彻底清空缓存：

```powershell
uv cache clean
```

判断口径：

```text
优先建议 uv cache prune。
不要频繁建议 uv cache clean。
彻底清空缓存后，后续安装依赖会重新下载，速度可能变慢。
```

---

## 9. 不建议操作

```text
不要建议用户重装 Python。
不要建议用户重装 uv。
不要建议在 C:\WINDOWS\system32 下 uv init。
不要建议把项目依赖装入全局 Python。
不要建议多个项目共用一个 .venv。
不要建议把项目默认放到 C 盘。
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
1. 涉及 Python 项目依赖时，优先使用 uv add / uv remove / uv sync。
2. 涉及运行 Python 文件时，优先使用 uv run python。
3. 涉及 VS Code 解释器时，选择项目 .venv\Scripts\python.exe。
4. 涉及空间占用时，优先检查 D:\python\uv\cache 和各项目 .venv。
5. 涉及网络失败时，先按共用网络 / v2rayN 规则排查，不要直接写入全局代理。
```
