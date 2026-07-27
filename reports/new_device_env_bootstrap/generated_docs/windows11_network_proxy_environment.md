# Windows 11 Clash / Network Environment Memory

Generated draft: 2026-05-27 17:43:31

Scope: Clash Verge, local proxy state, proxy variables, and connectivity checks

This file is generated from local discovery on a Windows 11 device. Review stable paths and conventions before promoting it into long-term memory.

## Summary

### Common Paths

- E:\App\clash\Clash Verge\clash-verge.exe: True
- E:\App\clash\Clash Verge\verge-mihomo.exe: True
- E:\App\clash\Clash Verge\verge-mihomo-alpha.exe: True
- C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev: True
- C:\Users\zsk\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev\logs: True

### Processes

- Clash/verge/mihomo processes:

```text
ProcessName            Id Path                                    
-----------            -- ----                                    
clash-verge         11552 E:\App\clash\Clash Verge\clash-verge.exe
clash-verge-service  7100                                         
verge-mihomo        14612
```

- Local port 7897:

```text
LocalAddress LocalPort  State OwningProcess
------------ ---------  ----- -------------
127.0.0.1         7897 Listen         14612
```


## Proxy Environment Variables

- HTTP_PROXY_upper: <empty>
- HTTPS_PROXY_upper: <empty>
- http_proxy_lower: <empty>
- https_proxy_lower: <empty>

## Connectivity

- skipped: Connectivity checks skipped by -SkipConnectivity.

## Rules

- Prefer Clash Verge TUN or virtual adapter mode when that is the real machine strategy.
- Do not write Git, npm, pip, or uv global proxy settings by default.
- Treat proxy environment variables as temporary unless confirmed persistent.
