# Windows 11 Rust Environment Memory

Generated draft: 2026-07-28 10:52:29

Scope: Rust, Cargo, rustup, MSVC, Windows SDK, and Rust project conventions

This file is generated from local discovery on a Windows 11 device. Review stable paths and conventions before promoting it into long-term memory.

## Summary

- rustc version: rustc 1.97.1 (8bab26f4f 2026-07-14)
- rustc paths: D:\rust\cargo\bin\rustc.exe
- Cargo version: cargo 1.97.1 (c980f4866 2026-06-30)
- Cargo paths: D:\rust\cargo\bin\cargo.exe
- rustup version: rustup 1.29.0 (28d1352db 2026-03-05)
- rustup paths: D:\rust\cargo\bin\rustup.exe
- rustup show:

```text
Default host: x86_64-pc-windows-msvc
rustup home:  D:\rust\rustup

installed toolchains
--------------------
stable-x86_64-pc-windows-msvc (active, default)

active toolchain
----------------
name: stable-x86_64-pc-windows-msvc
active because: it's the default toolchain
installed targets:
  x86_64-pc-windows-msvc
```

- Installed components:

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

- Installed targets: x86_64-pc-windows-msvc
- MSVC installation path: D:\vs\BuildTools
- MSVC installation version: 18.8.12021.73
- Windows SDK versions: 10.0.26100.0

## Project Convention

- Rust projects directory: D:\rust\projects
- Rust projects directory exists: True

## Environment Variables

- CARGO_HOME_process: D:\rust\cargo
- RUSTUP_HOME_process: D:\rust\rustup
- CARGO_HOME_user: <empty>
- RUSTUP_HOME_user: <empty>
- CARGO_HOME_machine: <empty>
- RUSTUP_HOME_machine: <empty>

## Rules

- Prefer rustup-managed stable MSVC toolchains on Windows.
- Keep Rust projects under the detected project convention directory.
- Do not modify persistent environment variables or Cargo registry settings during discovery.
