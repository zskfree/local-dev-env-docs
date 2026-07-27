# Windows 11 开发环境无损审计技能 (Audit Skill)

本技能用于对用户的 Windows 11 开发环境进行无损审计，并保持 `docs/` 目录下的 Markdown 环境记忆文档与真实系统状态同步。

## 技能路径

技能推荐根路径：
```text
D:\local-dev-env-docs\.agents\skills\windows_dev_env_audit_skill
```

## 核心脚本

只读审计脚本：
```text
scripts\audit_windows_dev_env.ps1
```

## 运行方式

在 PowerShell 中执行：
```powershell
cd D:\local-dev-env-docs

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\.agents\skills\windows_dev_env_audit_skill\scripts\audit_windows_dev_env.ps1 `
  -ProjectRoot "D:\local-dev-env-docs" `
  -DocsDir "D:\local-dev-env-docs\docs" `
  -OutDir "D:\local-dev-env-docs\reports"
```

## 报告输出

```text
D:\local-dev-env-docs\reports\windows_dev_env_audit_report.md
D:\local-dev-env-docs\reports\windows_dev_env_audit_snapshot.json
```

## 审计检测范围

本技能主要检测：
- Python / uv / pip 解释器与目录
- Git / VS Code 配置与凭据助手
- Node.js / npm / npx 全局与缓存路径
- v2rayN / 网络代理状态
- 可选的 GitHub / npm / uv / pip 线上连通性

## 安全承诺

本技能**不修改任何系统配置**。它只负责生成差异报告，供 AI 助手无损同步更新 `docs/` 下的 Markdown 文档。
