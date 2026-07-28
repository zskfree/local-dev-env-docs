param(
    [string]$ProjectRoot = "D:\local-dev-env-docs",
    [string]$DocsDir = "",
    [string]$OutDir = "",
    [switch]$SkipConnectivity
)

$ErrorActionPreference = "Continue"

if ([string]::IsNullOrWhiteSpace($DocsDir)) {
    $DocsDir = Join-Path $ProjectRoot "docs"
}
if ([string]::IsNullOrWhiteSpace($OutDir)) {
    $OutDir = Join-Path $ProjectRoot "reports"
}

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
        return (Test-Path $Path)
    } catch {
        return $false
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
    } else {
        $cleanValue = ((([string]$Value).Replace("`r", "") -split "`n") | ForEach-Object { $_.TrimEnd() }) -join "`n"
        $Lines.Add($cleanValue)
    }
    $Lines.Add('```')
    $Lines.Add("")
}

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$snapshot = [ordered]@{
    timestamp = $timestamp
    project_root = $ProjectRoot
    docs_dir = $DocsDir
    out_dir = $OutDir
    project_root_exists = Get-PathExists $ProjectRoot
    docs_dir_exists = Get-PathExists $DocsDir
    expected_docs = [ordered]@{
        python_uv = Join-Path $DocsDir "windows11_python_uv_environment_memory_clean.md"
        git_vscode = Join-Path $DocsDir "windows11_git_vscode_environment_memory_clean.md"
        node_npm = Join-Path $DocsDir "windows11_nodejs_npm_environment_memory_clean.md"
        rust = Join-Path $DocsDir "windows11_rust_environment_memory_clean.md"
        network_proxy = Join-Path $DocsDir "windows11_network_proxy_environment.md"
    }
    python_uv = [ordered]@{}
    git_vscode = [ordered]@{}
    node_npm = [ordered]@{}
    rust = [ordered]@{}
    network_proxy = [ordered]@{}
    connectivity = [ordered]@{}
}

foreach ($k in @($snapshot.expected_docs.Keys)) {
    $p = $snapshot.expected_docs[$k]
    $snapshot.expected_docs[$k] = [ordered]@{
        path = $p
        exists = Get-PathExists $p
    }
}

# Python / uv
$snapshot.python_uv.python_version = Run-Cmd 'python --version'
$snapshot.python_uv.python_path = Run-Cmd 'where.exe python'
$snapshot.python_uv.py312_version = Run-Cmd 'py -3.12 --version'
$snapshot.python_uv.pip_version = Run-Cmd 'python -m pip --version'
$snapshot.python_uv.uv_version = Run-Cmd 'uv --version'
$snapshot.python_uv.uv_path = Run-Cmd 'where.exe uv'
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

# Git / VS Code
$snapshot.git_vscode.git_version = Run-Cmd 'git --version'
$snapshot.git_vscode.git_path = Run-Cmd 'where.exe git'
$snapshot.git_vscode.git_config_global = Run-Cmd 'git config --global --list'
$snapshot.git_vscode.git_user_name = Run-Cmd 'git config --global user.name'
$snapshot.git_vscode.git_user_email = Run-Cmd 'git config --global user.email'
$snapshot.git_vscode.git_default_branch = Run-Cmd 'git config --global init.defaultBranch'
$snapshot.git_vscode.git_credential_helper = Run-Cmd 'git config --global credential.helper'
$snapshot.git_vscode.git_core_editor = Run-Cmd 'git config --global core.editor'
$snapshot.git_vscode.code_version = Run-Cmd 'code --version'
$snapshot.git_vscode.code_path = Run-Cmd 'where.exe code'

# Node / npm
$snapshot.node_npm.node_version = Run-Cmd 'node -v'
$snapshot.node_npm.node_path = Run-Cmd 'where.exe node'
$snapshot.node_npm.npm_version = Run-Cmd 'npm -v'
$snapshot.node_npm.npm_path = Run-Cmd 'where.exe npm'
$snapshot.node_npm.npx_version = Run-Cmd 'npx -v'
$snapshot.node_npm.npx_path = Run-Cmd 'where.exe npx'
$snapshot.node_npm.npm_prefix = Run-Cmd 'npm config get prefix'
$snapshot.node_npm.npm_cache = Run-Cmd 'npm config get cache'
$snapshot.node_npm.npm_registry = Run-Cmd 'npm config get registry'
$snapshot.node_npm.npm_proxy = Run-Cmd 'npm config get proxy'
$snapshot.node_npm.npm_https_proxy = Run-Cmd 'npm config get https-proxy'

# Rust / Cargo / MSVC
$snapshot.rust.rustc_version = Run-Cmd 'rustc --version'
$snapshot.rust.rustc_path = Run-Cmd 'where.exe rustc'
$snapshot.rust.cargo_version = Run-Cmd 'cargo --version'
$snapshot.rust.cargo_path = Run-Cmd 'where.exe cargo'
$snapshot.rust.rustup_version = Run-Cmd 'rustup --version 2>$null'
$snapshot.rust.rustup_path = Run-Cmd 'where.exe rustup'
$snapshot.rust.rustup_show = Run-Cmd 'rustup show'
$snapshot.rust.installed_components = Run-Cmd 'rustup component list --installed'
$snapshot.rust.installed_targets = Run-Cmd 'rustup target list --installed'
$snapshot.rust.rustfmt_version = Run-Cmd 'cargo fmt --version'
$snapshot.rust.clippy_version = Run-Cmd 'cargo clippy --version'
$snapshot.rust.env = [ordered]@{
    CARGO_HOME_process = $env:CARGO_HOME
    RUSTUP_HOME_process = $env:RUSTUP_HOME
    CARGO_HOME_user = [Environment]::GetEnvironmentVariable("CARGO_HOME", "User")
    RUSTUP_HOME_user = [Environment]::GetEnvironmentVariable("RUSTUP_HOME", "User")
    CARGO_HOME_machine = [Environment]::GetEnvironmentVariable("CARGO_HOME", "Machine")
    RUSTUP_HOME_machine = [Environment]::GetEnvironmentVariable("RUSTUP_HOME", "Machine")
}
$snapshot.rust.paths = [ordered]@{
    rust_root = Get-PathExists "D:\rust"
    cargo_home = Get-PathExists "D:\rust\cargo"
    cargo_bin = Get-PathExists "D:\rust\cargo\bin"
    rustup_home = Get-PathExists "D:\rust\rustup"
    projects = Get-PathExists "D:\rust\projects"
    visual_studio_build_tools = Get-PathExists "D:\vs\BuildTools"
    vswhere = Get-PathExists "C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe"
}
$snapshot.rust.msvc_installation_path = Run-Cmd '& ''C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'' -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath'
$snapshot.rust.msvc_installation_version = Run-Cmd '& ''C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'' -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationVersion'
$snapshot.rust.windows_sdk_versions = Run-Cmd 'Get-ChildItem -LiteralPath ''C:\Program Files (x86)\Windows Kits\10\Lib'' -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name | Sort-Object'

# Network / Proxy (v2rayN)
$snapshot.network_proxy.install_dir = "E:\App\clash\v2rayN-windows-64"
$snapshot.network_proxy.gui_config = "E:\App\clash\v2rayN-windows-64\guiConfigs\guiNConfig.json"
$snapshot.network_proxy.core_config = "E:\App\clash\v2rayN-windows-64\binConfigs\config.json"
$snapshot.network_proxy.logs_dir = "E:\App\clash\v2rayN-windows-64\guiLogs"
$snapshot.network_proxy.v2rayn_exe_exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\v2rayN.exe"
$snapshot.network_proxy.xray_exe_exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\bin\xray\xray.exe"
$snapshot.network_proxy.mihomo_exe_exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\bin\mihomo\mihomo.exe"
$snapshot.network_proxy.sing_box_exe_exists = Get-PathExists "E:\App\clash\v2rayN-windows-64\bin\sing_box\sing-box.exe"
$snapshot.network_proxy.gui_config_exists = Get-PathExists $snapshot.network_proxy.gui_config
$snapshot.network_proxy.core_config_exists = Get-PathExists $snapshot.network_proxy.core_config
$snapshot.network_proxy.logs_dir_exists = Get-PathExists $snapshot.network_proxy.logs_dir
$snapshot.network_proxy.processes = Run-Cmd 'Get-Process | Where-Object { $_.ProcessName -match ''v2rayN|xray|mihomo|sing-box|clash|verge'' } | Select-Object ProcessName, Id, Path | Format-Table -AutoSize'
$snapshot.network_proxy.system_proxy = Run-Cmd 'Get-ItemProperty -Path ''HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings'' | Select-Object ProxyEnable, ProxyServer | Format-List'
$snapshot.network_proxy.env_proxy = [ordered]@{
    HTTP_PROXY_upper = $env:HTTP_PROXY
    HTTPS_PROXY_upper = $env:HTTPS_PROXY
    http_proxy_lower = $env:http_proxy
    https_proxy_lower = $env:https_proxy
}

# Optional connectivity checks
if ($SkipConnectivity) {
    $snapshot.connectivity.skipped = "Connectivity checks skipped by -SkipConnectivity."
} else {
    $snapshot.connectivity.github_ls_remote = Run-Cmd 'git ls-remote https://github.com/git/git.git HEAD'
    $snapshot.connectivity.npm_react_version = Run-Cmd 'npm view react version'
    $snapshot.connectivity.uv_python_list_head = Run-Cmd 'uv python list | Select-Object -First 10'
    $snapshot.connectivity.pip_pandas_versions = Run-Cmd 'python -m pip index versions pandas | Select-Object -First 10'
    $snapshot.connectivity.cargo_crates_io = Run-Cmd 'cargo search serde --limit 1'
}

$jsonPath = Join-Path $OutDir "windows_dev_env_audit_snapshot.json"
$mdPath = Join-Path $OutDir "windows_dev_env_audit_report.md"

$snapshot | ConvertTo-Json -Depth 10 | Set-Content -Path $jsonPath -Encoding UTF8

$md = New-Object System.Collections.Generic.List[string]
$md.Add("# Windows 11 Local Development Environment Audit Report")
$md.Add("")
$md.Add("Generated at: $timestamp")
$md.Add("")
$md.Add("Project root: $ProjectRoot")
$md.Add("")
$md.Add("Docs dir: $DocsDir")
$md.Add("")
$md.Add("Reports dir: $OutDir")
$md.Add("")

$md.Add("## 1. Document Existence")
$md.Add("")
$md.Add("- Project root exists: $($snapshot.project_root_exists)")
$md.Add("- Docs dir exists: $($snapshot.docs_dir_exists)")
foreach ($k in @($snapshot.expected_docs.Keys)) {
    $doc = $snapshot.expected_docs[$k]
    $md.Add("- ${k}: $($doc.exists) - $($doc.path)")
}
$md.Add("")

$md.Add("## 2. Python / uv")
$md.Add("")
foreach ($k in @($snapshot.python_uv.Keys)) {
    if ($k -ne "env") {
        Add-Section -Lines $md -Title $k -Value $snapshot.python_uv[$k]
    }
}
$md.Add("### uv environment variables")
$md.Add("")
$md.Add('```text')
foreach ($k in @($snapshot.python_uv.env.Keys)) {
    $md.Add("$k=$($snapshot.python_uv.env[$k])")
}
$md.Add('```')
$md.Add("")

$md.Add("## 3. Git / VS Code")
$md.Add("")
foreach ($k in @($snapshot.git_vscode.Keys)) {
    Add-Section -Lines $md -Title $k -Value $snapshot.git_vscode[$k]
}

$md.Add("## 4. Node.js / npm")
$md.Add("")
foreach ($k in @($snapshot.node_npm.Keys)) {
    Add-Section -Lines $md -Title $k -Value $snapshot.node_npm[$k]
}

$md.Add("## 5. Rust / Cargo / MSVC")
$md.Add("")
foreach ($k in @($snapshot.rust.Keys)) {
    if ($k -notin @("env", "paths")) {
        Add-Section -Lines $md -Title $k -Value $snapshot.rust[$k]
    }
}
foreach ($group in @("env", "paths")) {
    $md.Add("### Rust $group")
    $md.Add("")
    $md.Add('```text')
    foreach ($k in @($snapshot.rust[$group].Keys)) {
        $md.Add("$k=$($snapshot.rust[$group][$k])")
    }
    $md.Add('```')
    $md.Add("")
}

$md.Add("## 6. Network / Proxy")
$md.Add("")
foreach ($k in @($snapshot.network_proxy.Keys)) {
    if ($k -ne "env_proxy") {
        Add-Section -Lines $md -Title $k -Value $snapshot.network_proxy[$k]
    }
}
$md.Add("### proxy environment variables")
$md.Add("")
$md.Add('```text')
foreach ($k in @($snapshot.network_proxy.env_proxy.Keys)) {
    $md.Add("$k=$($snapshot.network_proxy.env_proxy[$k])")
}
$md.Add('```')
$md.Add("")

$md.Add("## 7. Connectivity")
$md.Add("")
foreach ($k in @($snapshot.connectivity.Keys)) {
    Add-Section -Lines $md -Title $k -Value $snapshot.connectivity[$k]
}

$md.Add("## 8. Manual Review Guidance")
$md.Add("")
$md.Add("- Compare this report with the Markdown environment documents under `docs`.")
$md.Add("- Update a document only when version, executable path, environment variable, npm prefix/cache, uv/Rust directory, Git global config, MSVC toolchain, or proxy strategy changed.")
$md.Add("- Do not update long-term documents for dynamic proxy node, public IP, traffic usage, active connections, or temporary proxy variables.")
$md.Add("- This script only generates reports. It does not modify system configuration.")
$md.Add("")

$md | Set-Content -Path $mdPath -Encoding UTF8

Write-Host "Audit complete."
Write-Host "Report: $mdPath"
Write-Host "Snapshot: $jsonPath"
