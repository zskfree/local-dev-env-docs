# Windows 11 Local Development Environment Audit Report

Generated at: 2026-07-27 09:43:15

Project root: D:\local-dev-env-docs

Docs dir: D:\local-dev-env-docs\docs

Reports dir: D:\local-dev-env-docs\reports

## 1. Document Existence

- Project root exists: True
- Docs dir exists: True
- python_uv: True - D:\local-dev-env-docs\docs\windows11_python_uv_environment_memory_clean.md
- git_vscode: True - D:\local-dev-env-docs\docs\windows11_git_vscode_environment_memory_clean.md
- node_npm: True - D:\local-dev-env-docs\docs\windows11_nodejs_npm_environment_memory_clean.md
- network_proxy: True - D:\local-dev-env-docs\docs\windows11_network_proxy_environment.md

## 2. Python / uv

### python_version

```text
Python 3.12.10
```

### python_path

```text
D:\python\python312\python.exe
C:\Users\zsk\AppData\Local\Microsoft\WindowsApps\python.exe
```

### py312_version

```text
Python 3.12.10
```

### pip_version

```text
pip 25.0.1 from D:\python\python312\Lib\site-packages\pip (python 3.12)
```

### uv_version

```text
uv 0.11.16 (135a36367 2026-05-21 x86_64-pc-windows-msvc)
```

### uv_path

```text
D:\python\uv\bin\uv.exe
```

### uvx_path

```text
D:\python\uv\bin\uvx.exe
```

### uvw_path

```text
D:\python\uv\bin\uvw.exe
```

### uv_cache_dir

```text
D:\python\uv\cache
```

### uv_python_dir

```text
D:\python\uv\python
```

### uv_python_bin_dir

```text
D:\python\uv\python-bin
```

### uv_tool_dir

```text
D:\python\uv\tools
```

### uv_tool_bin_dir

```text
D:\python\uv\tools-bin
```

### uv environment variables

```text
UV_INSTALL_DIR=D:\python\uv\bin
UV_CACHE_DIR=D:\python\uv\cache
UV_PYTHON_INSTALL_DIR=D:\python\uv\python
UV_PYTHON_BIN_DIR=D:\python\uv\python-bin
UV_TOOL_DIR=D:\python\uv\tools
UV_TOOL_BIN_DIR=D:\python\uv\tools-bin
```

## 3. Git / VS Code

### git_version

```text
git version 2.54.0.windows.1
```

### git_path

```text
D:\git\Git\cmd\git.exe
```

### git_config_global

```text
core.editor="D:\vscode\Microsoft VS Code\bin\code" --wait
user.name=zskksz
user.email=m13263474893@gmail.com
init.defaultbranch=main
credential.helper=manager
safe.directory=D:/python/projects/Minimalist New Tab
safe.directory=D:/nodejs/projects/Minimalist New Tab
credential.http://git.tsintergy.com:8070.provider=gitlab
```

### git_user_name

```text
zskksz
```

### git_user_email

```text
m13263474893@gmail.com
```

### git_default_branch

```text
main
```

### git_credential_helper

```text
manager
```

### git_core_editor

```text
"D:\vscode\Microsoft VS Code\bin\code" --wait
```

### code_version

```text
1.129.0
125df4672b8a6a34975303c6b0baa124e560a4f7
x64
```

### code_path

```text
D:\vscode\Microsoft VS Code\bin\code
D:\vscode\Microsoft VS Code\bin\code.cmd
```

## 4. Node.js / npm

### node_version

```text
v24.16.0
```

### node_path

```text
D:\nodejs\nodejs\node.exe
```

### npm_version

```text
11.13.0
```

### npm_path

```text
D:\nodejs\nodejs\npm
D:\nodejs\nodejs\npm.cmd
```

### npx_version

```text
11.13.0
```

### npx_path

```text
D:\nodejs\nodejs\npx
D:\nodejs\nodejs\npx.cmd
```

### npm_prefix

```text
D:\nodejs\npm-global
```

### npm_cache

```text
D:\nodejs\npm-cache
```

### npm_registry

```text
https://registry.npmjs.org/
```

### npm_proxy

```text
null
```

### npm_https_proxy

```text
null
```

## 5. Network / Proxy

### install_dir

```text
E:\App\clash\v2rayN-windows-64
```

### gui_config

```text
E:\App\clash\v2rayN-windows-64\guiConfigs\guiNConfig.json
```

### core_config

```text
E:\App\clash\v2rayN-windows-64\binConfigs\config.json
```

### logs_dir

```text
E:\App\clash\v2rayN-windows-64\guiLogs
```

### v2rayn_exe_exists

```text
True
```

### xray_exe_exists

```text
True
```

### mihomo_exe_exists

```text
True
```

### sing_box_exe_exists

```text
True
```

### gui_config_exists

```text
True
```

### core_config_exists

```text
True
```

### logs_dir_exists

```text
True
```

### processes

```text
ProcessName    Id Path
-----------    -- ----
v2rayN      10120     
xray         8140
```

### system_proxy

```text
ProxyEnable : 0
ProxyServer : 127.0.0.1:10808
```

### proxy environment variables

```text
HTTP_PROXY_upper=
HTTPS_PROXY_upper=
http_proxy_lower=
https_proxy_lower=
```

## 6. Connectivity

### github_ls_remote

```text
9a0c4701dcd5725c4184599322b52933ff5005ca	HEAD
```

### npm_react_version

```text
19.2.8
```

### uv_python_list_head

```text
cpython-3.15.0b1-windows-x86_64-none                 <download available>
cpython-3.15.0b1+freethreaded-windows-x86_64-none    <download available>
cpython-3.14.5-windows-x86_64-none                   <download available>
cpython-3.14.5+freethreaded-windows-x86_64-none      <download available>
cpython-3.13.13-windows-x86_64-none                  <download available>
cpython-3.13.13+freethreaded-windows-x86_64-none     <download available>
cpython-3.12.13-windows-x86_64-none                  <download available>
cpython-3.12.10-windows-x86_64-none                  D:\python\python312\python.exe
cpython-3.11.15-windows-x86_64-none                  <download available>
cpython-3.10.20-windows-x86_64-none                  <download available>
```

### pip_pandas_versions

```text
powershell : WARNING: pip index is currently an experimental command. It may be removed/changed in a future release wit
hout prior warning.
所在位置 D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1:20 字符: 19
+ ...   $output = powershell -NoProfile -ExecutionPolicy Bypass -Command $C ...
+                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (WARNING: pip in... prior warning.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
 
pandas (3.0.5)
Available versions: 3.0.5, 3.0.3, 3.0.2, 3.0.1, 3.0.0, 2.3.3, 2.3.2, 2.3.1, 2.3.0, 2.2.3, 2.2.2, 2.2.1, 2.2.0, 2.1.4, 2.1.3, 2.1.2, 2.1.1, 2.1.0, 2.0.3, 2.0.2, 2.0.1, 2.0.0, 1.5.3, 1.5.2, 1.5.1, 1.5.0, 1.4.4, 1.4.3, 1.4.2, 1.4.1, 1.4.0, 1.3.5, 1.3.4, 1.3.3, 1.3.2, 1.3.1, 1.3.0, 1.2.5, 1.2.4, 1.2.3, 1.2.2, 1.2.1, 1.2.0, 1.1.5, 1.1.4, 1.1.3, 1.1.2, 1.1.1, 1.1.0, 1.0.5, 1.0.4, 1.0.3, 1.0.2, 1.0.1, 1.0.0, 0.25.3, 0.25.2, 0.25.1, 0.25.0, 0.24.2, 0.24.1, 0.24.0, 0.23.4, 0.23.3, 0.23.2, 0.23.1, 0.23.0, 0.22.0, 0.21.1, 0.21.0, 0.20.3, 0.20.2, 0.20.1, 0.20.0, 0.19.2, 0.19.1, 0.19.0, 0.18.1, 0.18.0, 0.17.1, 0.17.0, 0.16.2, 0.16.1, 0.16.0, 0.15.2, 0.15.1, 0.15.0, 0.14.1, 0.14.0, 0.13.1, 0.13.0, 0.12.0, 0.11.0, 0.10.1, 0.10.0, 0.9.1, 0.9.0, 0.8.1, 0.8.0, 0.7.3, 0.7.2, 0.7.1, 0.7.0, 0.6.1, 0.6.0, 0.5.0, 0.4.3, 0.4.2, 0.4.1, 0.4.0, 0.3.0, 0.2, 0.1

[notice] A new release of pip is available: 25.0.1 -> 26.1.2
[notice] To update, run: python.exe -m pip install --upgrade pip
```

## 7. Manual Review Guidance

- Compare this report with the Markdown environment documents under docs.
- Update a document only when version, executable path, environment variable, npm prefix/cache, uv directory, Git global config, or proxy strategy changed.
- Do not update long-term documents for dynamic proxy node, public IP, traffic usage, active connections, or temporary proxy variables.
- This script only generates reports. It does not modify system configuration.

