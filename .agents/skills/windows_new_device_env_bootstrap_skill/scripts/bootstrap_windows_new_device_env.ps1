param(
    [string]$ProjectRoot = "D:\local-dev-env-docs",
    [string]$DocsDir = "",
    [string]$OutDir = "",
    [switch]$SkipConnectivity,
    [switch]$WriteDocs,
    [switch]$ForceWriteDocs
)

$ErrorActionPreference = "Continue"

if ([string]::IsNullOrWhiteSpace($DocsDir)) {
    $DocsDir = Join-Path $ProjectRoot "docs"
}
if ([string]::IsNullOrWhiteSpace($OutDir)) {
    $OutDir = Join-Path $ProjectRoot "reports"
}

$BootstrapDir = Join-Path $OutDir "new_device_env_bootstrap"
$GeneratedDocsDir = Join-Path $BootstrapDir "generated_docs"

function Run-Cmd {
    param([string]$Command)
    try {
        $output = powershell -NoProfile -ExecutionPolicy Bypass -Command $Command 2>&1
        return ($output | Out-String).Trim()
    } catch {
        return "ERROR: $($_.Exception.Message)"
    }
}

function Get-PathExists {
    param([string]$Path)
    try {
        return (Test-Path -LiteralPath $Path)
    } catch {
        return $false
    }
}

function Get-ToolSnapshot {
    param(
        [string]$Name,
        [string]$VersionCommand,
        [string[]]$CandidatePaths = @()
    )

    $candidates = [ordered]@{}
    foreach ($candidate in $CandidatePaths) {
        $candidates[$candidate] = Get-PathExists $candidate
    }

    return [ordered]@{
        version = Run-Cmd $VersionCommand
        where = Run-Cmd "where.exe $Name"
        command_sources = Run-Cmd "Get-Command $Name -All | Select-Object -ExpandProperty Source"
        candidate_paths = $candidates
    }
}

function Add-Section {
    param(
        [System.Collections.Generic.List[string]]$Lines,
        [string]$Title,
        [object]$Value
    )
    $Lines.Add("### $Title")
    $Lines.Add("")
    $Lines.Add('```text')
    if ($null -eq $Value -or [string]::IsNullOrWhiteSpace([string]$Value)) {
        $Lines.Add("<empty>")
    } elseif ($Value -is [System.Collections.IDictionary]) {
        foreach ($k in @($Value.Keys)) {
            $Lines.Add("$k=$($Value[$k])")
        }
    } else {
        $cleanValue = ((([string]$Value).Replace("`r", "") -split "`n") | ForEach-Object { $_.TrimEnd() }) -join "`n"
        $Lines.Add($cleanValue)
    }
    $Lines.Add('```')
    $Lines.Add("")
}

function Add-KeyValue {
    param(
        [System.Collections.Generic.List[string]]$Lines,
        [string]$Key,
        [object]$Value
    )
    if ($null -eq $Value -or [string]::IsNullOrWhiteSpace([string]$Value)) {
        $Lines.Add("- ${Key}: <empty>")
    } else {
        $text = (((([string]$Value).Replace("`r", "") -split "`n") | ForEach-Object { $_.TrimEnd() }) -join "`n").Trim()
        if ($text.Contains("`n")) {
            $Lines.Add("- ${Key}:")
            $Lines.Add("")
            $Lines.Add('```text')
            $Lines.Add($text)
            $Lines.Add('```')
            $Lines.Add("")
        } else {
            $Lines.Add("- ${Key}: $text")
        }
    }
}

function New-Doc {
    param(
        [string]$Title,
        [string]$Scope,
        [scriptblock]$Body
    )

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("# $Title")
    $lines.Add("")
    $lines.Add("Generated draft: $timestamp")
    $lines.Add("")
    $lines.Add("Scope: $Scope")
    $lines.Add("")
    $lines.Add("This file is generated from local discovery on a Windows 11 device. Review stable paths and conventions before promoting it into long-term memory.")
    $lines.Add("")
    & $Body $lines
    return $lines
}

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

New-Item -ItemType Directory -Force -Path $BootstrapDir | Out-Null
New-Item -ItemType Directory -Force -Path $GeneratedDocsDir | Out-Null

$snapshot = [ordered]@{
    timestamp = $timestamp
    project_root = $ProjectRoot
    docs_dir = $DocsDir
    out_dir = $OutDir
    bootstrap_dir = $BootstrapDir
    generated_docs_dir = $GeneratedDocsDir
    project_root_exists = Get-PathExists $ProjectRoot
    docs_dir_exists = Get-PathExists $DocsDir
    system = [ordered]@{}
    directories = [ordered]@{}
    python_uv = [ordered]@{}
    git_vscode = [ordered]@{}
    node_npm = [ordered]@{}
    rust = [ordered]@{}
    network_proxy = [ordered]@{}
    connectivity = [ordered]@{}
}

try {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    $snapshot.system.os_caption = $os.Caption
    $snapshot.system.os_version = $os.Version
    $snapshot.system.os_build = $os.BuildNumber
} catch {
    $windowsVersion = Get-ItemProperty -LiteralPath "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion" -ErrorAction SilentlyContinue
    $snapshot.system.os_caption = $windowsVersion.ProductName
    $snapshot.system.os_version = $windowsVersion.DisplayVersion
    $snapshot.system.os_build = "$($windowsVersion.CurrentBuild).$($windowsVersion.UBR)"
    if ([int]$windowsVersion.CurrentBuild -ge 22000) {
        $snapshot.system.os_caption = $snapshot.system.os_caption -replace "Windows 10", "Windows 11"
    }
    $snapshot.system.os_discovery_note = "Win32_OperatingSystem was unavailable; used the read-only Windows CurrentVersion registry key."
}
$snapshot.system.machine_name = $env:COMPUTERNAME
$snapshot.system.user_name = $env:USERNAME
$snapshot.system.user_profile = $env:USERPROFILE
$snapshot.system.powershell_version = $PSVersionTable.PSVersion.ToString()
$snapshot.system.path_entries = (($env:Path -split ';') | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }) -join "`n"
$snapshot.system.drives = Run-Cmd 'Get-PSDrive -PSProvider FileSystem | Select-Object Name, Root, Used, Free | Format-Table -AutoSize'

$snapshot.directories.python_projects = [ordered]@{
    path = "D:\python\projects"
    exists = Get-PathExists "D:\python\projects"
}
$snapshot.directories.node_projects = [ordered]@{
    path = "D:\nodejs\projects"
    exists = Get-PathExists "D:\nodejs\projects"
}
$snapshot.directories.rust_projects = [ordered]@{
    path = "D:\rust\projects"
    exists = Get-PathExists "D:\rust\projects"
}
$snapshot.directories.docs = [ordered]@{
    path = $DocsDir
    exists = Get-PathExists $DocsDir
}
$snapshot.directories.reports = [ordered]@{
    path = $OutDir
    exists = Get-PathExists $OutDir
}

$snapshot.python_uv.python = Get-ToolSnapshot "python" "python --version" @(
    "D:\python\python312\python.exe",
    "C:\Python312\python.exe",
    "C:\Program Files\Python312\python.exe"
)
$snapshot.python_uv.py_launcher = Get-ToolSnapshot "py" "py -0p" @(
    "C:\Windows\py.exe"
)
$snapshot.python_uv.pip_version = Run-Cmd 'python -m pip --version'
$snapshot.python_uv.pip_config = Run-Cmd 'python -m pip config list'
$snapshot.python_uv.uv = Get-ToolSnapshot "uv" "uv --version" @(
    "D:\python\uv\bin\uv.exe",
    "$env:USERPROFILE\.local\bin\uv.exe"
)
$snapshot.python_uv.uvx_path = Run-Cmd 'where.exe uvx'
$snapshot.python_uv.uvw_path = Run-Cmd 'where.exe uvw'
$snapshot.python_uv.uv_cache_dir = Run-Cmd 'uv cache dir'
$snapshot.python_uv.uv_python_dir = Run-Cmd 'uv python dir'
$snapshot.python_uv.uv_python_bin_dir = Run-Cmd 'uv python dir --bin'
$snapshot.python_uv.uv_tool_dir = Run-Cmd 'uv tool dir'
$snapshot.python_uv.uv_tool_bin_dir = Run-Cmd 'uv tool dir --bin'
$snapshot.python_uv.env = [ordered]@{
    UV_INSTALL_DIR = $env:UV_INSTALL_DIR
    UV_CACHE_DIR = $env:UV_CACHE_DIR
    UV_PYTHON_INSTALL_DIR = $env:UV_PYTHON_INSTALL_DIR
    UV_PYTHON_BIN_DIR = $env:UV_PYTHON_BIN_DIR
    UV_TOOL_DIR = $env:UV_TOOL_DIR
    UV_TOOL_BIN_DIR = $env:UV_TOOL_BIN_DIR
}

$snapshot.git_vscode.git = Get-ToolSnapshot "git" "git --version" @(
    "D:\git\Git\cmd\git.exe",
    "D:\git\Git\bin\git.exe",
    "C:\Program Files\Git\cmd\git.exe"
)
$snapshot.git_vscode.git_config_global = Run-Cmd 'git config --global --list'
$snapshot.git_vscode.git_user_name = Run-Cmd 'git config --global user.name'
$snapshot.git_vscode.git_user_email = Run-Cmd 'git config --global user.email'
$snapshot.git_vscode.git_default_branch = Run-Cmd 'git config --global init.defaultBranch'
$snapshot.git_vscode.git_credential_helper = Run-Cmd 'git config --global credential.helper'
$snapshot.git_vscode.git_core_editor = Run-Cmd 'git config --global core.editor'
$snapshot.git_vscode.code = Get-ToolSnapshot "code" "code --version" @(
    "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd",
    "D:\Microsoft VS Code\bin\code.cmd",
    "C:\Program Files\Microsoft VS Code\bin\code.cmd"
)

$snapshot.node_npm.node = Get-ToolSnapshot "node" "node -v" @(
    "D:\nodejs\node.exe",
    "D:\nodejs\nodejs\node.exe",
    "C:\Program Files\nodejs\node.exe"
)
$snapshot.node_npm.npm = Get-ToolSnapshot "npm" "npm -v" @(
    "D:\nodejs\npm.cmd",
    "D:\nodejs\nodejs\npm.cmd",
    "C:\Program Files\nodejs\npm.cmd"
)
$snapshot.node_npm.npx = Get-ToolSnapshot "npx" "npx -v" @(
    "D:\nodejs\npx.cmd",
    "D:\nodejs\nodejs\npx.cmd",
    "C:\Program Files\nodejs\npx.cmd"
)
$snapshot.node_npm.npm_prefix = Run-Cmd 'npm config get prefix'
$snapshot.node_npm.npm_cache = Run-Cmd 'npm config get cache'
$snapshot.node_npm.npm_registry = Run-Cmd 'npm config get registry'
$snapshot.node_npm.npm_proxy = Run-Cmd 'npm config get proxy'
$snapshot.node_npm.npm_https_proxy = Run-Cmd 'npm config get https-proxy'
$snapshot.node_npm.npm_userconfig = Run-Cmd 'npm config get userconfig'

$snapshot.rust.rustc = Get-ToolSnapshot "rustc" "rustc --version" @(
    "D:\rust\cargo\bin\rustc.exe",
    "$env:USERPROFILE\.cargo\bin\rustc.exe"
)
$snapshot.rust.cargo = Get-ToolSnapshot "cargo" "cargo --version" @(
    "D:\rust\cargo\bin\cargo.exe",
    "$env:USERPROFILE\.cargo\bin\cargo.exe"
)
$snapshot.rust.rustup = Get-ToolSnapshot "rustup" "rustup --version 2>`$null" @(
    "D:\rust\cargo\bin\rustup.exe",
    "$env:USERPROFILE\.cargo\bin\rustup.exe"
)
$snapshot.rust.rustup_show = Run-Cmd 'rustup show'
$snapshot.rust.installed_components = Run-Cmd 'rustup component list --installed'
$snapshot.rust.installed_targets = Run-Cmd 'rustup target list --installed'
$snapshot.rust.env = [ordered]@{
    CARGO_HOME_process = $env:CARGO_HOME
    RUSTUP_HOME_process = $env:RUSTUP_HOME
    CARGO_HOME_user = [Environment]::GetEnvironmentVariable("CARGO_HOME", "User")
    RUSTUP_HOME_user = [Environment]::GetEnvironmentVariable("RUSTUP_HOME", "User")
    CARGO_HOME_machine = [Environment]::GetEnvironmentVariable("CARGO_HOME", "Machine")
    RUSTUP_HOME_machine = [Environment]::GetEnvironmentVariable("RUSTUP_HOME", "Machine")
}
$snapshot.rust.msvc_installation_path = Run-Cmd '& ''C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'' -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath'
$snapshot.rust.msvc_installation_version = Run-Cmd '& ''C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'' -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationVersion'
$snapshot.rust.windows_sdk_versions = Run-Cmd 'Get-ChildItem -LiteralPath ''C:\Program Files (x86)\Windows Kits\10\Lib'' -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name | Sort-Object'

$snapshot.network_proxy.common_paths = [ordered]@{
    v2rayn_exe_exists = [ordered]@{
        path = "E:\App\clash\v2rayN-windows-64\v2rayN.exe"
        exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\v2rayN.exe"
    }
    xray_exe_exists = [ordered]@{
        path = "E:\App\clash\v2rayN-windows-64\bin\xray.exe"
        exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\bin\xray.exe"
    }
    mihomo_exe_exists = [ordered]@{
        path = "E:\App\clash\v2rayN-windows-64\bin\mihomo.exe"
        exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\bin\mihomo.exe"
    }
    config_dir = [ordered]@{
        path = "E:\App\clash\v2rayN-windows-64\guiConfigs"
        exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\guiConfigs"
    }
    logs_dir = [ordered]@{
        path = "E:\App\clash\v2rayN-windows-64\guiLogs"
        exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\guiLogs"
    }
}
$snapshot.network_proxy.processes = Run-Cmd 'Get-Process | Where-Object { $_.ProcessName -match ''v2rayN|xray|mihomo|sing-box|clash|verge'' } | Select-Object ProcessName, Id, Path | Format-Table -AutoSize'
$snapshot.network_proxy.port_10808 = Run-Cmd 'Get-NetTCPConnection -LocalPort 10808 -ErrorAction SilentlyContinue | Select-Object LocalAddress, LocalPort, State, OwningProcess | Format-Table -AutoSize'
$snapshot.network_proxy.env_proxy = [ordered]@{
    HTTP_PROXY_upper = $env:HTTP_PROXY
    HTTPS_PROXY_upper = $env:HTTPS_PROXY
    http_proxy_lower = $env:http_proxy
    https_proxy_lower = $env:https_proxy
}

if ($SkipConnectivity) {
    $snapshot.connectivity.skipped = "Connectivity checks skipped by -SkipConnectivity."
} else {
    $snapshot.connectivity.github_ls_remote = Run-Cmd 'git ls-remote https://github.com/git/git.git HEAD'
    $snapshot.connectivity.npm_react_version = Run-Cmd 'npm view react version'
    $snapshot.connectivity.uv_python_list_head = Run-Cmd 'uv python list | Select-Object -First 10'
    $snapshot.connectivity.pip_pandas_versions = Run-Cmd 'python -m pip index versions pandas | Select-Object -First 10'
    $snapshot.connectivity.cargo_crates_io = Run-Cmd 'cargo search serde --limit 1'
}

$jsonPath = Join-Path $BootstrapDir "windows_new_device_env_bootstrap_snapshot.json"
$mdPath = Join-Path $BootstrapDir "windows_new_device_env_bootstrap_report.md"
$snapshot | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath $jsonPath -Encoding UTF8

$report = New-Object System.Collections.Generic.List[string]
$report.Add("# Windows New Device Environment Bootstrap Report")
$report.Add("")
$report.Add("Generated at: $timestamp")
$report.Add("")
$report.Add("Project root: $ProjectRoot")
$report.Add("")
$report.Add("Docs dir: $DocsDir")
$report.Add("")
$report.Add("Bootstrap dir: $BootstrapDir")
$report.Add("")
$report.Add("Generated docs dir: $GeneratedDocsDir")
$report.Add("")

$report.Add("## 1. System")
$report.Add("")
foreach ($k in @($snapshot.system.Keys)) {
    Add-Section -Lines $report -Title $k -Value $snapshot.system[$k]
}

$report.Add("## 2. Project Directories")
$report.Add("")
foreach ($k in @($snapshot.directories.Keys)) {
    Add-Section -Lines $report -Title $k -Value $snapshot.directories[$k]
}

$report.Add("## 3. Python / uv")
$report.Add("")
foreach ($k in @($snapshot.python_uv.Keys)) {
    Add-Section -Lines $report -Title $k -Value ($snapshot.python_uv[$k] | ConvertTo-Json -Depth 8)
}

$report.Add("## 4. Git / VS Code")
$report.Add("")
foreach ($k in @($snapshot.git_vscode.Keys)) {
    Add-Section -Lines $report -Title $k -Value ($snapshot.git_vscode[$k] | ConvertTo-Json -Depth 8)
}

$report.Add("## 5. Node.js / npm")
$report.Add("")
foreach ($k in @($snapshot.node_npm.Keys)) {
    Add-Section -Lines $report -Title $k -Value ($snapshot.node_npm[$k] | ConvertTo-Json -Depth 8)
}

$report.Add("## 6. Rust / Cargo / MSVC")
$report.Add("")
foreach ($k in @($snapshot.rust.Keys)) {
    Add-Section -Lines $report -Title $k -Value ($snapshot.rust[$k] | ConvertTo-Json -Depth 8)
}

$report.Add("## 7. Network / Proxy")
$report.Add("")
foreach ($k in @($snapshot.network_proxy.Keys)) {
    Add-Section -Lines $report -Title $k -Value ($snapshot.network_proxy[$k] | ConvertTo-Json -Depth 8)
}

$report.Add("## 8. Connectivity")
$report.Add("")
foreach ($k in @($snapshot.connectivity.Keys)) {
    Add-Section -Lines $report -Title $k -Value $snapshot.connectivity[$k]
}

$report.Add("## 9. Review Guidance")
$report.Add("")
$report.Add("- Generated docs are drafts. Review them before copying to `docs`.")
$report.Add("- Keep stable paths, versions, package manager directories, and project conventions.")
$report.Add("- Avoid documenting public IP, current proxy node, traffic usage, and temporary proxy variables as long-term facts.")
$report.Add("- This script only writes reports and generated Markdown drafts. It does not modify system configuration.")
$report.Add("")
$report | Set-Content -LiteralPath $mdPath -Encoding UTF8

$pythonDoc = New-Doc "Windows 11 Python / uv Environment Memory" "Python, pip, uv, uvx, uvw, and Python project conventions" {
    param($lines)
    $lines.Add("## Summary")
    $lines.Add("")
    Add-KeyValue $lines "Python version" $snapshot.python_uv.python.version
    Add-KeyValue $lines "Python paths" $snapshot.python_uv.python.where
    Add-KeyValue $lines "py launcher" $snapshot.python_uv.py_launcher.where
    Add-KeyValue $lines "pip version" $snapshot.python_uv.pip_version
    Add-KeyValue $lines "uv version" $snapshot.python_uv.uv.version
    Add-KeyValue $lines "uv paths" $snapshot.python_uv.uv.where
    Add-KeyValue $lines "uv cache dir" $snapshot.python_uv.uv_cache_dir
    Add-KeyValue $lines "uv python dir" $snapshot.python_uv.uv_python_dir
    Add-KeyValue $lines "uv python bin dir" $snapshot.python_uv.uv_python_bin_dir
    Add-KeyValue $lines "uv tool dir" $snapshot.python_uv.uv_tool_dir
    Add-KeyValue $lines "uv tool bin dir" $snapshot.python_uv.uv_tool_bin_dir
    $lines.Add("")
    $lines.Add("## Project Convention")
    $lines.Add("")
    Add-KeyValue $lines "Python projects directory" $snapshot.directories.python_projects.path
    Add-KeyValue $lines "Python projects directory exists" $snapshot.directories.python_projects.exists
    $lines.Add("")
    $lines.Add("## Environment Variables")
    $lines.Add("")
    foreach ($k in @($snapshot.python_uv.env.Keys)) { Add-KeyValue $lines $k $snapshot.python_uv.env[$k] }
    $lines.Add("")
    $lines.Add("## Rules")
    $lines.Add("")
    $lines.Add("- Prefer project-local `.venv` for uv projects.")
    $lines.Add("- Prefer `uv add`, `uv run`, and `uv sync` for project dependencies.")
    $lines.Add("- Do not install dependencies into global Python by default.")
}

$gitDoc = New-Doc "Windows 11 Git / VS Code Environment Memory" "Git, Git global configuration, credentials, and VS Code CLI" {
    param($lines)
    $lines.Add("## Summary")
    $lines.Add("")
    Add-KeyValue $lines "Git version" $snapshot.git_vscode.git.version
    Add-KeyValue $lines "Git paths" $snapshot.git_vscode.git.where
    Add-KeyValue $lines "Git user.name" $snapshot.git_vscode.git_user_name
    Add-KeyValue $lines "Git user.email" $snapshot.git_vscode.git_user_email
    Add-KeyValue $lines "Git default branch" $snapshot.git_vscode.git_default_branch
    Add-KeyValue $lines "Git credential helper" $snapshot.git_vscode.git_credential_helper
    Add-KeyValue $lines "Git core.editor" $snapshot.git_vscode.git_core_editor
    Add-KeyValue $lines "VS Code version" $snapshot.git_vscode.code.version
    Add-KeyValue $lines "VS Code CLI paths" $snapshot.git_vscode.code.where
    $lines.Add("")
    $lines.Add("## Global Git Config")
    $lines.Add("")
    Add-KeyValue $lines "git config --global --list" $snapshot.git_vscode.git_config_global
    $lines.Add("")
    $lines.Add("## Rules")
    $lines.Add("")
    $lines.Add("- Keep default branch as `main` when that matches the real global config.")
    $lines.Add("- Use Git Credential Manager when configured.")
    $lines.Add("- Do not rewrite Git global proxy settings by default.")
}

$nodeDoc = New-Doc "Windows 11 Node.js / npm Environment Memory" "Node.js, npm, npx, npm directories, and frontend project conventions" {
    param($lines)
    $lines.Add("## Summary")
    $lines.Add("")
    Add-KeyValue $lines "Node version" $snapshot.node_npm.node.version
    Add-KeyValue $lines "Node paths" $snapshot.node_npm.node.where
    Add-KeyValue $lines "npm version" $snapshot.node_npm.npm.version
    Add-KeyValue $lines "npm paths" $snapshot.node_npm.npm.where
    Add-KeyValue $lines "npx version" $snapshot.node_npm.npx.version
    Add-KeyValue $lines "npx paths" $snapshot.node_npm.npx.where
    Add-KeyValue $lines "npm prefix" $snapshot.node_npm.npm_prefix
    Add-KeyValue $lines "npm cache" $snapshot.node_npm.npm_cache
    Add-KeyValue $lines "npm registry" $snapshot.node_npm.npm_registry
    Add-KeyValue $lines "npm proxy" $snapshot.node_npm.npm_proxy
    Add-KeyValue $lines "npm https-proxy" $snapshot.node_npm.npm_https_proxy
    Add-KeyValue $lines "npm userconfig" $snapshot.node_npm.npm_userconfig
    $lines.Add("")
    $lines.Add("## Project Convention")
    $lines.Add("")
    Add-KeyValue $lines "Node/frontend projects directory" $snapshot.directories.node_projects.path
    Add-KeyValue $lines "Node/frontend projects directory exists" $snapshot.directories.node_projects.exists
    $lines.Add("")
    $lines.Add("## Rules")
    $lines.Add("")
    $lines.Add("- Keep npm prefix/cache aligned with the real machine.")
    $lines.Add("- Do not write npm global proxy settings by default.")
}

$rustDoc = New-Doc "Windows 11 Rust Environment Memory" "Rust, Cargo, rustup, MSVC, Windows SDK, and Rust project conventions" {
    param($lines)
    $lines.Add("## Summary")
    $lines.Add("")
    Add-KeyValue $lines "rustc version" $snapshot.rust.rustc.version
    Add-KeyValue $lines "rustc paths" $snapshot.rust.rustc.where
    Add-KeyValue $lines "Cargo version" $snapshot.rust.cargo.version
    Add-KeyValue $lines "Cargo paths" $snapshot.rust.cargo.where
    Add-KeyValue $lines "rustup version" $snapshot.rust.rustup.version
    Add-KeyValue $lines "rustup paths" $snapshot.rust.rustup.where
    Add-KeyValue $lines "rustup show" $snapshot.rust.rustup_show
    Add-KeyValue $lines "Installed components" $snapshot.rust.installed_components
    Add-KeyValue $lines "Installed targets" $snapshot.rust.installed_targets
    Add-KeyValue $lines "MSVC installation path" $snapshot.rust.msvc_installation_path
    Add-KeyValue $lines "MSVC installation version" $snapshot.rust.msvc_installation_version
    Add-KeyValue $lines "Windows SDK versions" $snapshot.rust.windows_sdk_versions
    $lines.Add("")
    $lines.Add("## Project Convention")
    $lines.Add("")
    Add-KeyValue $lines "Rust projects directory" $snapshot.directories.rust_projects.path
    Add-KeyValue $lines "Rust projects directory exists" $snapshot.directories.rust_projects.exists
    $lines.Add("")
    $lines.Add("## Environment Variables")
    $lines.Add("")
    foreach ($k in @($snapshot.rust.env.Keys)) { Add-KeyValue $lines $k $snapshot.rust.env[$k] }
    $lines.Add("")
    $lines.Add("## Rules")
    $lines.Add("")
    $lines.Add("- Prefer rustup-managed stable MSVC toolchains on Windows.")
    $lines.Add("- Keep Rust projects under the detected project convention directory.")
    $lines.Add("- Do not modify persistent environment variables or Cargo registry settings during discovery.")
}

$networkProxyDoc = New-Doc "Windows 11 Network / Proxy Environment Memory" "v2rayN, local proxy state, proxy variables, and connectivity checks" {
    param($lines)
    $lines.Add("## Summary")
    $lines.Add("")
    $lines.Add("### Common Paths")
    $lines.Add("")
    foreach ($k in @($snapshot.network_proxy.common_paths.Keys)) { Add-KeyValue $lines $k $snapshot.network_proxy.common_paths[$k] }
    $lines.Add("")
    $lines.Add("### Processes")
    $lines.Add("")
    Add-KeyValue $lines "Proxy processes (v2rayN/xray/mihomo/sing-box/clash/verge)" $snapshot.network_proxy.processes
    Add-KeyValue $lines "Local port 10808" $snapshot.network_proxy.port_10808
    $lines.Add("")
    $lines.Add("## Proxy Environment Variables")
    $lines.Add("")
    foreach ($k in @($snapshot.network_proxy.env_proxy.Keys)) { Add-KeyValue $lines $k $snapshot.network_proxy.env_proxy[$k] }
    $lines.Add("")
    $lines.Add("## Connectivity")
    $lines.Add("")
    foreach ($k in @($snapshot.connectivity.Keys)) { Add-KeyValue $lines $k $snapshot.connectivity[$k] }
    $lines.Add("")
    $lines.Add("## Rules")
    $lines.Add("")
    $lines.Add("- Prefer proxy TUN or virtual adapter mode when that is the real machine strategy.")
    $lines.Add("- Do not write Git, npm, pip, or uv global proxy settings by default.")
    $lines.Add("- Treat proxy environment variables as temporary unless confirmed persistent.")
}

$docMap = [ordered]@{
    "windows11_python_uv_environment_memory_clean.md" = $pythonDoc
    "windows11_git_vscode_environment_memory_clean.md" = $gitDoc
    "windows11_nodejs_npm_environment_memory_clean.md" = $nodeDoc
    "windows11_rust_environment_memory_clean.md" = $rustDoc
    "windows11_network_proxy_environment.md" = $networkProxyDoc
}

foreach ($fileName in @($docMap.Keys)) {
    $target = Join-Path $GeneratedDocsDir $fileName
    $docMap[$fileName] | Set-Content -LiteralPath $target -Encoding UTF8
}

$promoted = New-Object System.Collections.Generic.List[string]
if ($WriteDocs) {
    New-Item -ItemType Directory -Force -Path $DocsDir | Out-Null
    foreach ($fileName in @($docMap.Keys)) {
        $source = Join-Path $GeneratedDocsDir $fileName
        $target = Join-Path $DocsDir $fileName
        if ((Test-Path -LiteralPath $target) -and (-not $ForceWriteDocs)) {
            Write-Warning "Skipped existing doc without -ForceWriteDocs: $target"
            continue
        }
        Copy-Item -LiteralPath $source -Destination $target -Force:$ForceWriteDocs
        $promoted.Add($target)
    }
}

Write-Host "Bootstrap discovery complete."
Write-Host "Report: $mdPath"
Write-Host "Snapshot: $jsonPath"
Write-Host "Generated docs: $GeneratedDocsDir"
if ($WriteDocs) {
    Write-Host "Promoted docs:"
    foreach ($p in $promoted) {
        Write-Host "  $p"
    }
}
