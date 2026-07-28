# Windows New Device Environment Bootstrap Report

Generated at: 2026-07-28 10:52:29

Project root: D:\local-dev-env-docs

Docs dir: D:\local-dev-env-docs\docs

Bootstrap dir: D:\local-dev-env-docs\reports\new_device_env_bootstrap

Generated docs dir: D:\local-dev-env-docs\reports\new_device_env_bootstrap\generated_docs

## 1. System

### os_caption

```text
Windows 11 Pro
```

### os_version

```text
25H2
```

### os_build

```text
26200.8875
```

### os_discovery_note

```text
Win32_OperatingSystem was unavailable; used the read-only Windows CurrentVersion registry key.
```

### machine_name

```text
ZSKKSZ
```

### user_name

```text
zsk
```

### user_profile

```text
C:\Users\zsk
```

### powershell_version

```text
5.1.26100.8875
```

### path_entries

```text
C:\Users\zsk\.codex\tmp\arg0\codex-arg0BYkpp2
C:\Users\zsk\.cache\codex-runtimes\codex-primary-runtime\dependencies\bin\override
D:\python\python312\Scripts\
D:\python\python312\
C:\WINDOWS\system32
C:\WINDOWS
C:\WINDOWS\System32\Wbem
C:\WINDOWS\System32\WindowsPowerShell\v1.0\
C:\WINDOWS\System32\OpenSSH\
E:\App\bandzip\here\Bandizip\
D:\git\Git\cmd
D:\nodejs\nodejs\
C:\Program Files\NVIDIA Corporation\NVIDIA App\NvDLISR
C:\Program Files (x86)\NVIDIA Corporation\PhysX\Common
D:\rust\cargo\bin
C:\Users\zsk\.cargo\bin
C:\Users\zsk\AppData\Local\Microsoft\WindowsApps
D:\vscode\Microsoft VS Code\bin
D:\python\uv\bin
D:\python\uv\tools-bin
D:\python\uv\python-bin
C:\Users\zsk\AppData\Roaming\npm
D:\nodejs\npm-global
D:\vscode\Antigravity IDE\bin
C:\Users\zsk\.cache\codex-runtimes\codex-primary-runtime\dependencies\bin\fallback
C:\Users\zsk\.cache\codex-runtimes\codex-primary-runtime\dependencies\native\git\cmd
C:\Users\zsk\AppData\Local\OpenAI\Codex\bin\3e42d49ad3e35a50
C:\Program Files\WindowsApps\OpenAI.Codex_26.721.4979.0_x64__2p2nqsd0c76g0\app\resources
```

### drives

```text
Name Root Used Free
---- ---- ---- ----
C    C:\     0
D    D:\     0
E    E:\     0
```

## 2. Project Directories

### python_projects

```text
path=D:\python\projects
exists=True
```

### node_projects

```text
path=D:\nodejs\projects
exists=True
```

### rust_projects

```text
path=D:\rust\projects
exists=True
```

### docs

```text
path=D:\local-dev-env-docs\docs
exists=True
```

### reports

```text
path=D:\local-dev-env-docs\reports
exists=True
```

## 3. Python / uv

### python

```text
{
    "version":  "Python 3.12.10",
    "where":  "D:\\python\\python312\\python.exe",
    "command_sources":  "D:\\python\\python312\\python.exe",
    "candidate_paths":  {
                            "D:\\python\\python312\\python.exe":  true,
                            "C:\\Python312\\python.exe":  false,
                            "C:\\Program Files\\Python312\\python.exe":  false
                        }
}
```

### py_launcher

```text
{
    "version":  "-V:3.12 *        D:\\python\\python312\\python.exe",
    "where":  "C:\\Windows\\py.exe",
    "command_sources":  "C:\\WINDOWS\\py.exe",
    "candidate_paths":  {
                            "C:\\Windows\\py.exe":  true
                        }
}
```

### pip_version

```text
"pip 25.0.1 from D:\\python\\python312\\Lib\\site-packages\\pip (python 3.12)"
```

### pip_config

```text
""
```

### uv

```text
{
    "version":  "uv 0.11.16 (135a36367 2026-05-21 x86_64-pc-windows-msvc)",
    "where":  "D:\\python\\uv\\bin\\uv.exe",
    "command_sources":  "D:\\python\\uv\\bin\\uv.exe",
    "candidate_paths":  {
                            "D:\\python\\uv\\bin\\uv.exe":  true,
                            "C:\\Users\\zsk\\.local\\bin\\uv.exe":  false
                        }
}
```

### uvx_path

```text
"D:\\python\\uv\\bin\\uvx.exe"
```

### uvw_path

```text
"D:\\python\\uv\\bin\\uvw.exe"
```

### uv_cache_dir

```text
"D:\\python\\uv\\cache"
```

### uv_python_dir

```text
"D:\\python\\uv\\python"
```

### uv_python_bin_dir

```text
"D:\\python\\uv\\python-bin"
```

### uv_tool_dir

```text
"D:\\python\\uv\\tools"
```

### uv_tool_bin_dir

```text
"D:\\python\\uv\\tools-bin"
```

### env

```text
{
    "UV_INSTALL_DIR":  "D:\\python\\uv\\bin",
    "UV_CACHE_DIR":  "D:\\python\\uv\\cache",
    "UV_PYTHON_INSTALL_DIR":  "D:\\python\\uv\\python",
    "UV_PYTHON_BIN_DIR":  "D:\\python\\uv\\python-bin",
    "UV_TOOL_DIR":  "D:\\python\\uv\\tools",
    "UV_TOOL_BIN_DIR":  "D:\\python\\uv\\tools-bin"
}
```

## 4. Git / VS Code

### git

```text
{
    "version":  "git version 2.54.0.windows.1",
    "where":  "D:\\git\\Git\\cmd\\git.exe\r\nC:\\Users\\zsk\\.cache\\codex-runtimes\\codex-primary-runtime\\dependencies\\native\\git\\cmd\\git.exe",
    "command_sources":  "D:\\git\\Git\\cmd\\git.exe\r\nC:\\Users\\zsk\\.cache\\codex-runtimes\\codex-primary-runtime\\dependencies\\native\\git\\cmd\\git.exe",
    "candidate_paths":  {
                            "D:\\git\\Git\\cmd\\git.exe":  true,
                            "D:\\git\\Git\\bin\\git.exe":  true,
                            "C:\\Program Files\\Git\\cmd\\git.exe":  false
                        }
}
```

### git_config_global

```text
"core.editor=\"D:\\vscode\\Microsoft VS Code\\bin\\code\" --wait\r\nuser.name=zskksz\r\nuser.email=m13263474893@gmail.com\r\ninit.defaultbranch=main\r\ncredential.helper=manager\r\nsafe.directory=D:/python/projects/Minimalist New Tab\r\nsafe.directory=D:/nodejs/projects/Minimalist New Tab\r\ncredential.http://git.tsintergy.com:8070.provider=gitlab"
```

### git_user_name

```text
"zskksz"
```

### git_user_email

```text
"m13263474893@gmail.com"
```

### git_default_branch

```text
"main"
```

### git_credential_helper

```text
"manager"
```

### git_core_editor

```text
"\"D:\\vscode\\Microsoft VS Code\\bin\\code\" --wait"
```

### code

```text
{
    "version":  "1.129.0\r\n125df4672b8a6a34975303c6b0baa124e560a4f7\r\nx64",
    "where":  "D:\\vscode\\Microsoft VS Code\\bin\\code\r\nD:\\vscode\\Microsoft VS Code\\bin\\code.cmd",
    "command_sources":  "D:\\vscode\\Microsoft VS Code\\bin\\code.cmd\r\nD:\\vscode\\Microsoft VS Code\\bin\\code",
    "candidate_paths":  {
                            "C:\\Users\\zsk\\AppData\\Local\\Programs\\Microsoft VS Code\\bin\\code.cmd":  false,
                            "D:\\Microsoft VS Code\\bin\\code.cmd":  false,
                            "C:\\Program Files\\Microsoft VS Code\\bin\\code.cmd":  false
                        }
}
```

## 5. Node.js / npm

### node

```text
{
    "version":  "v24.16.0",
    "where":  "D:\\nodejs\\nodejs\\node.exe",
    "command_sources":  "D:\\nodejs\\nodejs\\node.exe",
    "candidate_paths":  {
                            "D:\\nodejs\\node.exe":  false,
                            "D:\\nodejs\\nodejs\\node.exe":  true,
                            "C:\\Program Files\\nodejs\\node.exe":  false
                        }
}
```

### npm

```text
{
    "version":  "11.13.0",
    "where":  "D:\\nodejs\\nodejs\\npm\r\nD:\\nodejs\\nodejs\\npm.cmd",
    "command_sources":  "D:\\nodejs\\nodejs\\npm.ps1\r\nD:\\nodejs\\nodejs\\npm.cmd\r\nD:\\nodejs\\nodejs\\npm",
    "candidate_paths":  {
                            "D:\\nodejs\\npm.cmd":  false,
                            "D:\\nodejs\\nodejs\\npm.cmd":  true,
                            "C:\\Program Files\\nodejs\\npm.cmd":  false
                        }
}
```

### npx

```text
{
    "version":  "11.13.0",
    "where":  "D:\\nodejs\\nodejs\\npx\r\nD:\\nodejs\\nodejs\\npx.cmd",
    "command_sources":  "D:\\nodejs\\nodejs\\npx.ps1\r\nD:\\nodejs\\nodejs\\npx.cmd\r\nD:\\nodejs\\nodejs\\npx",
    "candidate_paths":  {
                            "D:\\nodejs\\npx.cmd":  false,
                            "D:\\nodejs\\nodejs\\npx.cmd":  true,
                            "C:\\Program Files\\nodejs\\npx.cmd":  false
                        }
}
```

### npm_prefix

```text
"D:\\nodejs\\npm-global"
```

### npm_cache

```text
"D:\\nodejs\\npm-cache"
```

### npm_registry

```text
"https://registry.npmjs.org/"
```

### npm_proxy

```text
"null"
```

### npm_https_proxy

```text
"null"
```

### npm_userconfig

```text
"C:\\Users\\zsk\\.npmrc"
```

## 6. Rust / Cargo / MSVC

### rustc

```text
{
    "version":  "rustc 1.97.1 (8bab26f4f 2026-07-14)",
    "where":  "D:\\rust\\cargo\\bin\\rustc.exe",
    "command_sources":  "D:\\rust\\cargo\\bin\\rustc.exe",
    "candidate_paths":  {
                            "D:\\rust\\cargo\\bin\\rustc.exe":  true,
                            "C:\\Users\\zsk\\.cargo\\bin\\rustc.exe":  false
                        }
}
```

### cargo

```text
{
    "version":  "cargo 1.97.1 (c980f4866 2026-06-30)",
    "where":  "D:\\rust\\cargo\\bin\\cargo.exe",
    "command_sources":  "D:\\rust\\cargo\\bin\\cargo.exe",
    "candidate_paths":  {
                            "D:\\rust\\cargo\\bin\\cargo.exe":  true,
                            "C:\\Users\\zsk\\.cargo\\bin\\cargo.exe":  false
                        }
}
```

### rustup

```text
{
    "version":  "rustup 1.29.0 (28d1352db 2026-03-05)",
    "where":  "D:\\rust\\cargo\\bin\\rustup.exe",
    "command_sources":  "D:\\rust\\cargo\\bin\\rustup.exe",
    "candidate_paths":  {
                            "D:\\rust\\cargo\\bin\\rustup.exe":  true,
                            "C:\\Users\\zsk\\.cargo\\bin\\rustup.exe":  false
                        }
}
```

### rustup_show

```text
"Default host: x86_64-pc-windows-msvc\r\nrustup home:  D:\\rust\\rustup\r\n\r\ninstalled toolchains\r\n--------------------\r\nstable-x86_64-pc-windows-msvc (active, default)\r\n\r\nactive toolchain\r\n----------------\r\nname: stable-x86_64-pc-windows-msvc\r\nactive because: it\u0027s the default toolchain\r\ninstalled targets:\r\n  x86_64-pc-windows-msvc"
```

### installed_components

```text
"cargo-x86_64-pc-windows-msvc\r\nclippy-x86_64-pc-windows-msvc\r\nrust-analyzer-x86_64-pc-windows-msvc\r\nrust-docs-x86_64-pc-windows-msvc\r\nrust-src\r\nrust-std-x86_64-pc-windows-msvc\r\nrustc-x86_64-pc-windows-msvc\r\nrustfmt-x86_64-pc-windows-msvc"
```

### installed_targets

```text
"x86_64-pc-windows-msvc"
```

### env

```text
{
    "CARGO_HOME_process":  "D:\\rust\\cargo",
    "RUSTUP_HOME_process":  "D:\\rust\\rustup",
    "CARGO_HOME_user":  null,
    "RUSTUP_HOME_user":  null,
    "CARGO_HOME_machine":  null,
    "RUSTUP_HOME_machine":  null
}
```

### msvc_installation_path

```text
"D:\\vs\\BuildTools"
```

### msvc_installation_version

```text
"18.8.12021.73"
```

### windows_sdk_versions

```text
"10.0.26100.0"
```

## 7. Network / Proxy

### common_paths

```text
{
    "v2rayn_exe_exists":  {
                              "path":  "E:\\App\\clash\\v2rayN-windows-64\\v2rayN.exe",
                              "exists":  true
                          },
    "xray_exe_exists":  {
                            "path":  "E:\\App\\clash\\v2rayN-windows-64\\bin\\xray.exe",
                            "exists":  false
                        },
    "mihomo_exe_exists":  {
                              "path":  "E:\\App\\clash\\v2rayN-windows-64\\bin\\mihomo.exe",
                              "exists":  false
                          },
    "config_dir":  {
                       "path":  "E:\\App\\clash\\v2rayN-windows-64\\guiConfigs",
                       "exists":  true
                   },
    "logs_dir":  {
                     "path":  "E:\\App\\clash\\v2rayN-windows-64\\guiLogs",
                     "exists":  true
                 }
}
```

### processes

```text
"ProcessName   Id Path\r\n-----------   -- ----\r\nv2rayN      7432     \r\nxray        8532"
```

### port_10808

```text
""
```

### env_proxy

```text
{
    "HTTP_PROXY_upper":  "http://127.0.0.1:10808",
    "HTTPS_PROXY_upper":  "http://127.0.0.1:10808",
    "http_proxy_lower":  "http://127.0.0.1:10808",
    "https_proxy_lower":  "http://127.0.0.1:10808"
}
```

## 8. Connectivity

### skipped

```text
Connectivity checks skipped by -SkipConnectivity.
```

## 9. Review Guidance

- Generated docs are drafts. Review them before copying to docs.
- Keep stable paths, versions, package manager directories, and project conventions.
- Avoid documenting public IP, current proxy node, traffic usage, and temporary proxy variables as long-term facts.
- This script only writes reports and generated Markdown drafts. It does not modify system configuration.

