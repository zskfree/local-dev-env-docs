# Windows 11 Clash Verge / 网络代理环境记忆文档

> 用途：供后续 AI、Codex、开发工具了解本机网络代理、Clash Verge、TUN 模式、端口和常见排障策略。  
> 系统：Windows 11  
> Shell：PowerShell  
> 记录时间：2026-05-27
> 最近核查：2026-06-02 11:33

---

## 1. 总体结论

本机使用 Clash Verge 作为主要网络代理工具。

当前常用网络模式：

```text
Clash Verge + Mihomo 内核
虚拟网卡模式 / TUN 模式：开启
系统代理：关闭
代理模式：规则模式
端口：7897
复制环境变量类型：PowerShell
```

核心原则：

```text
通常依赖 TUN / 虚拟网卡模式接管网络请求。
不要默认给 Git、npm、pip、uv 写入全局代理。
如果 GitHub、npm、pip、uv 访问异常，应先测试连接，再临时设置 PowerShell 代理环境变量。
```

---

## 2. 安装位置

Clash Verge 安装目录：

```text
E:\App\clash\Clash Verge
```

主要程序：

```text
E:\App\clash\Clash Verge\clash-verge.exe
E:\App\clash\Clash Verge\verge-mihomo.exe
E:\App\clash\Clash Verge\verge-mihomo-alpha.exe
```

卸载程序：

```text
E:\App\clash\Clash Verge\uninstall.exe
```

---

## 3. 配置目录、内核目录、日志目录

配置目录：

```text
C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev
```

内核目录：

```text
E:\App\clash\Clash Verge
```

日志目录：

```text
C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev\logs
```

---

## 4. 当前基础设置

基础设置：

```text
语言：中文
主题：系统
复制环境变量类型：PowerShell
启动页面：首页
端口：7897
日志等级：Info
Clash 内核：Mihomo
Mihomo 内核版本：v1.19.25
```

系统设置：

```text
虚拟网卡模式：开启
系统代理：关闭
开机自启：关闭
静默启动：关闭
```

Clash 设置：

```text
局域网连接：关闭
DNS 覆写：关闭
IPv6：开启
统一延迟：开启
```

代理模式：

```text
规则模式
```

---

## 5. 虚拟网卡 / TUN 模式详细配置

虚拟网卡模式当前配置：

```text
TUN 模式堆栈：GVisor
虚拟网卡名称：Mihomo
自动设置全局路由：开启
严格路由：关闭
自动选择流量出口接口：开启
DNS 劫持：any:53
最大传输单元 MTU：1500
排除自定义网段：空
```

说明：

```text
当前主要依靠 TUN 模式处理命令行工具和应用的网络请求。
在该模式下，Git、npm、pip、uv、VS Code 等工具通常不需要单独写入代理。
```

---

## 6. 代理端口

常用代理端口：

```text
7897
```

PowerShell 临时代理写法：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7897"
$env:HTTPS_PROXY="http://127.0.0.1:7897"
```

清除当前 PowerShell 窗口代理：

```powershell
Remove-Item Env:HTTP_PROXY -ErrorAction SilentlyContinue
Remove-Item Env:HTTPS_PROXY -ErrorAction SilentlyContinue
```

说明：

```text
临时代理只对当前 PowerShell 窗口生效。
关闭窗口后失效。
优先使用临时代理，不要优先写入全局代理。
```

---

## 7. Git / npm / pip / uv 代理策略

默认策略：

```text
不要默认写入 Git 全局代理。
不要默认写入 npm 全局代理。
不要默认写入 pip 全局代理。
不要默认写入 uv 全局代理。
```

原因：

```text
当前 Clash Verge 已开启 TUN / 虚拟网卡模式。
如果再写死全局代理，Clash 未启动或端口变化时，相关工具可能无法联网。
```

网络异常时的处理顺序：

```text
1. 确认 Clash Verge 是否启动。
2. 确认虚拟网卡模式 / TUN 模式是否开启。
3. 确认代理模式是否为规则模式。
4. 测试目标服务连接。
5. 如仍失败，再在当前 PowerShell 临时设置 HTTP_PROXY / HTTPS_PROXY。
6. 只有长期异常时，才考虑写入某个工具的全局代理。
```

---

## 8. 常用连接测试

### 8.1 GitHub

测试：

```powershell
git ls-remote https://github.com/git/git.git
```

如果失败，临时代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7897"
$env:HTTPS_PROXY="http://127.0.0.1:7897"

git ls-remote https://github.com/git/git.git
```

不建议一开始就写入：

```powershell
git config --global http.proxy http://127.0.0.1:7897
git config --global https.proxy http://127.0.0.1:7897
```

---

### 8.2 npm

测试：

```powershell
npm view react version
```

如失败，临时代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7897"
$env:HTTPS_PROXY="http://127.0.0.1:7897"

npm view react version
```

不建议默认写入：

```powershell
npm config set proxy http://127.0.0.1:7897
npm config set https-proxy http://127.0.0.1:7897
```

---

### 8.3 pip / uv

测试 uv：

```powershell
uv python list
```

测试 pip：

```powershell
python -m pip index versions pandas
```

如失败，临时代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7897"
$env:HTTPS_PROXY="http://127.0.0.1:7897"
```

---

## 9. 动态信息说明

以下信息属于动态状态，不应作为长期固定配置：

```text
当前节点
订阅名称
订阅流量
更新时间
当前公网 IP
当前出口地区
实时上传 / 下载速度
活跃连接数
```

这些信息只适合排查当时网络状态，不适合作为长期环境配置依据。

---

## 10. 给后续 AI 的快速判断摘要

```text
用户使用 Windows 11。
本机网络代理工具为 Clash Verge。
Clash Verge 安装在 E:\App\clash\Clash Verge。
配置目录为 C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev。
日志目录为 C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev\logs。
内核目录为 E:\App\clash\Clash Verge。
当前使用 Mihomo 内核，版本 v1.19.25。
常用端口为 7897。
当前主要使用虚拟网卡模式 / TUN 模式。
系统代理通常关闭。
代理模式通常为规则模式。
TUN 堆栈为 GVisor。
虚拟网卡名称为 Mihomo。
自动设置全局路由开启。
严格路由关闭。
自动选择流量出口接口开启。
DNS 劫持为 any:53。
MTU 为 1500。
DNS 覆写关闭。
IPv6 开启。
统一延迟开启。
不要默认给 Git、npm、pip、uv 写入全局代理。
网络异常时，优先检查 Clash/TUN 状态，再使用 PowerShell 临时代理。
```

---

## 11. 操作原则

```text
1. 不要建议用户默认开启系统代理；当前主要依赖 TUN 模式。
2. 不要默认写入 Git 全局代理。
3. 不要默认写入 npm 全局代理。
4. 不要默认写入 pip 或 uv 全局代理。
5. 遇到 GitHub、npm、pip、uv 网络失败时，先测试连接。
6. 临时排障优先使用 PowerShell 环境变量 HTTP_PROXY / HTTPS_PROXY。
7. 只有长期异常时，才考虑对具体工具写入全局代理。
8. 不要把当前节点、订阅流量、IP 信息当作长期固定配置。
```
