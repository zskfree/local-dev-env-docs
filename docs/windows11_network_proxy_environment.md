# Windows 11 v2rayN / 网络代理环境记忆文档

> 适用对象：供后续 AI、Codex、开发工具了解本机网络代理、v2rayN、TUN 模式、链式代理、端口和常见排障策略。  
> 系统：Windows 11  
> Shell：PowerShell  
> 记录时间：2026-07-03  
> 最近核查：2026-07-27 09:43

---

## 1. 总体结论

本机使用 v2rayN 作为主要网络代理工具。Clash Verge 仍已安装但基本不再使用。

当前常用网络模式：

```text
v2rayN + Xray 内核（Xray 26.6.1）
虚拟网卡模式 / TUN 模式：开启
系统代理：关闭（一般不同时开启 TUN 模式和系统代理）
代理模式：规则模式
本地入站端口：10808（mixed 协议，同时支持 SOCKS 和 HTTP）
链式代理：有时开启，有时不开启（用户按需切换）
```

核心原则：

```text
目前主要依靠 v2rayN 的 TUN 模式接管系统及命令行网络请求，一般不同时开启系统代理。
不要默认给 Git、npm、pip、uv 写入全局代理。
如果 GitHub、npm、pip、uv 访问异常，应先测试连接，再临时设置 PowerShell 代理环境变量。
```

---

## 2. 安装位置

v2rayN 安装目录：

```text
E:\App\clash\v2rayN-windows-64
```

主要程序：

```text
E:\App\clash\v2rayN-windows-64\v2rayN.exe
```

可用的内核（位于 bin 子目录）：

```text
E:\App\clash\v2rayN-windows-64\bin\xray\xray.exe       # Xray 26.6.1（当前主要使用）
E:\App\clash\v2rayN-windows-64\bin\mihomo\mihomo.exe    # Mihomo（备选）
E:\App\clash\v2rayN-windows-64\bin\sing_box\sing-box.exe # sing-box（备选）
```

Clash Verge 仍安装在 E:\App\clash\Clash Verge，但已不是主要代理工具。

---

## 3. 配置目录、内核目录、日志目录

GUI 配置文件：

```text
E:\App\clash\v2rayN-windows-64\guiConfigs\guiNConfig.json
```

GUI 数据库：

```text
E:\App\clash\v2rayN-windows-64\guiConfigs\guiNDB.db
```

运行时生成的内核配置：

```text
E:\App\clash\v2rayN-windows-64\binConfigs\config.json
```

日志目录：

```text
E:\App\clash\v2rayN-windows-64\guiLogs
```

路由规则集目录：

```text
E:\App\clash\v2rayN-windows-64\bin\srss
```

---

## 4. 当前基础设置

基础设置：

```text
语言：简体中文（zh-Hans）
日志等级：warning
开机自启：关闭
启用统计：关闭
显示实时速度：关闭
启用硬件加速：关闭
启用日志：开启
```

系统代理设置：

```text
系统代理开关：默认关闭（一般不同时开启 TUN 模式和系统代理）
系统代理地址：127.0.0.1:10808
系统代理例外：localhost;127.*;10.*;172.16.*~172.31.*;192.168.*
不代理本地地址：是
```

Clash UI 设置（v2rayN 内置的 Clash 面板）：

```text
规则模式：0（Rule 模式）
IPv6：关闭
```

---

## 5. 虚拟网卡 / TUN 模式详细配置

TUN 模式当前配置（来自 guiNConfig.json）：

```text
TUN 模式：开启
自动路由（AutoRoute）：开启
严格路由（StrictRoute）：开启
MTU：9000
IPv6 地址：关闭
ICMP 路由：rule
```

TUN 入站配置（来自运行时 config.json）：

```text
虚拟网卡名称：xray_tun
网关：172.18.0.1/30
自动系统路由表：0.0.0.0/0
自动出站接口：auto
```

说明：

```text
目前主要依靠 TUN 模式。
TUN 模式通过 Xray 内核的 tun 入站直接接管系统和命令行工具的网络流量。
一般不同时开启系统代理，避免重复代理或网络冲突。
```

---

## 6. 本地入站端口

本地入站监听：

```text
端口：10808
协议：mixed（同时支持 SOCKS5 和 HTTP）
监听地址：127.0.0.1
UDP：开启
嗅探（Sniffing）：开启，覆盖 http 和 tls
认证：无认证（noauth）
```

Windows 系统代理当前状态：

```text
ProxyEnable：1（已启用）
ProxyServer：127.0.0.1:10808
```

PowerShell 临时代理写法：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"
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

## 7. 链式代理

v2rayN 当前配置了链式代理（chain proxy）功能，用户按需开启或关闭。

链式代理工作原理：

```text
链式代理开启时，流量经过两跳：
  第一跳（dialerProxy）：通过 VLESS + Reality 协议连接到中转服务器（Azure 上的自建节点）
  第二跳（proxy）：通过 SOCKS 协议连接到落地服务器，最终访问互联网

流量路径：本机 → VLESS+Reality 中转服务器 → SOCKS 落地服务器 → 目标网站

链式代理关闭时，流量直接通过单个出站节点访问互联网，不经过中转。
```

说明：

```text
用户有时使用链式代理（经过中转），有时不使用（直连落地）。
具体使用哪个节点、是否链式，属于动态选择，不应作为固定配置依据。
链式代理的具体服务器地址、认证信息属于敏感信息，不记录在本文档中。
```

---

## 8. DNS 配置

当前 DNS 设置（来自 guiNConfig.json）：

```text
使用系统 Hosts：关闭
添加常用 Hosts：开启
FakeIP：关闭
全局 FakeIP：开启
阻止绑定查询：开启
直连 DNS：119.29.29.29
远程 DNS：https://cloudflare-dns.com/dns-query
引导 DNS：119.29.29.29
```

DNS 路由规则：

```text
直连 DNS（119.29.29.29）用于：国内域名（geosite:cn、geosite:private）、DNS 服务商域名
远程 DNS（Cloudflare DoH）用于：Google 域名（geosite:google）及其他非国内域名
```

---

## 9. 路由规则

域名策略：

```text
domainStrategy：AsIs
```

主要路由规则摘要：

```text
1. 阻止 UDP 135/137-139/5353 端口流量
2. 阻止组播地址流量（224.0.0.0/3, ff00::/8）
3. DNS 端口 53 流量由内核 DNS 模块处理
4. 代理内核自身进程流量直连（不经过代理）
5. 阻止 UDP 443 端口流量
6. Google 域名走代理出站
7. 私有 IP 直连
8. 国内 DNS 服务商域名直连
9. 国内 IP（geoip:cn）直连
10. 国内域名（geosite:cn）直连
11. 其他流量走代理出站
```

---

## 10. Git / npm / pip / uv 代理策略

默认策略：

```text
不要默认写入 Git 全局代理。
不要默认写入 npm 全局代理。
不要默认写入 pip 全局代理。
不要默认写入 uv 全局代理。
```

原因：

```text
目前主要使用 v2rayN 的 TUN 模式，由虚拟网卡接管网络请求，一般不同时开启系统代理。
如果再给工具写死全局代理，v2rayN 未启动或端口变化时，相关工具可能反而无法联网。
```

网络异常时的处理顺序：

```text
1. 确认 v2rayN 是否启动。
2. 确认 TUN 模式是否开启。
3. 测试目标服务连接。
4. 如仍失败，再在当前 PowerShell 临时设置 HTTP_PROXY / HTTPS_PROXY。
5. 只有长期异常时，才考虑写入某个工具的全局代理。
```

---

## 11. 常用连接测试

### 11.1 GitHub

测试：

```powershell
git ls-remote https://github.com/git/git.git
```

如果失败，临时代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"

git ls-remote https://github.com/git/git.git
```

不建议一开始就写入：

```powershell
git config --global http.proxy http://127.0.0.1:10808
git config --global https.proxy http://127.0.0.1:10808
```

---

### 11.2 npm

测试：

```powershell
npm view react version
```

如失败，临时代理后重试：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"

npm view react version
```

不建议默认写入：

```powershell
npm config set proxy http://127.0.0.1:10808
npm config set https-proxy http://127.0.0.1:10808
```

---

### 11.3 pip / uv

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
$env:HTTP_PROXY="http://127.0.0.1:10808"
$env:HTTPS_PROXY="http://127.0.0.1:10808"
```

---

## 12. 动态信息说明

以下信息属于动态状态，不应作为长期固定配置：

```text
当前选择的节点
是否使用链式代理
当前公网 IP
当前出口地区
实时上传 / 下载速度
活跃连接数
订阅流量
```

这些信息只适合排查当时网络状态，不适合作为长期环境配置依据。

---

## 13. 给后续 AI 的快速判断摘要

```text
用户使用 Windows 11。
本机主要网络代理工具为 v2rayN。
v2rayN 安装在 E:\App\clash\v2rayN-windows-64。
主程序为 v2rayN.exe。
GUI 配置文件为 E:\App\clash\v2rayN-windows-64\guiConfigs\guiNConfig.json。
运行时内核配置为 E:\App\clash\v2rayN-windows-64\binConfigs\config.json。
日志目录为 E:\App\clash\v2rayN-windows-64\guiLogs。
当前使用 Xray 内核，版本 26.6.1。
另有 mihomo 和 sing-box 内核可用。
本地入站端口为 10808（mixed 协议，支持 SOCKS 和 HTTP）。
TUN 模式已开启，AutoRoute 开启，StrictRoute 开启，MTU 9000。
系统代理默认关闭（一般不同时开启 TUN 模式和系统代理）。
支持链式代理（VLESS+Reality 中转 → SOCKS 落地），用户按需切换。
DNS 直连使用 119.29.29.29，远程使用 Cloudflare DoH。
路由规则：国内直连，国外走代理。
Clash Verge 仍安装在 E:\App\clash\Clash Verge，但已不是主要工具。
不要默认给 Git、npm、pip、uv 写入全局代理。
网络异常时，优先检查 v2rayN/TUN 状态，再使用 PowerShell 临时代理（端口 10808）。
```

---

## 14. 操作原则

```text
1. 不要建议用户重装 v2rayN。
2. 不要默认写入 Git 全局代理。
3. 不要默认写入 npm 全局代理。
4. 不要默认写入 pip 或 uv 全局代理。
5. 遇到 GitHub、npm、pip、uv 网络失败时，先测试连接。
6. 临时排障优先使用 PowerShell 环境变量 HTTP_PROXY / HTTPS_PROXY（端口 10808）。
7. 只有长期异常时，才考虑对具体工具写入全局代理。
8. 不要把当前节点、链式代理状态、IP 信息当作长期固定配置。
9. 不要建议用户切换回 Clash Verge，除非用户主动提出。
10. 链式代理的具体服务器信息属于敏感信息，不记录、不展示。
```

---

## 15. 关联知识库文档

- [v2rayN_浏览器强制代理配置指南.md](file:///D:/local-dev-env-docs/docs/knowledge/v2rayN_浏览器强制代理配置指南.md)：TUN 模式下针对特定浏览器进程强制走全局代理（解决多出口国家不一致、防 AI 网页检测风险）的设置与排障指南。
