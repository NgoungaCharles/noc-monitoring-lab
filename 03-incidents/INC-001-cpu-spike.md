# File: 03-incidents/INC-001-cpu-spike.md

# INC-001 — CPU Utilization Critical: NOC-WinServer

| Field | Detail |
|---|---|
| Incident ID | INC-001 |
| Date | 2026-03-26 |
| Severity | HIGH (P2) |
| Affected host | NOC-WinServer |
| Alert source | Zabbix 6.4 |
| Status | Resolved |

## Timeline
| Time | Action |
|---|---|
| 10:25 | CPU begins rising above baseline |
| 10:27 | Zabbix trigger fires — alert in Problems dashboard |
| 10:29 | Ticket INC-001 opened in ITSM |
| 10:30 | RDP to server — PowerShell at 91% CPU identified |
| 10:30 | Process terminated |
| 10:32 | Alert clears — ticket resolved |

## Root cause
CPU stress script executed as part of lab simulation.

## SLA
| Metric | Target | Actual | Status |
|---|---|---|---|
| Time to detect | <5 min | 2 min | MET |
| Time to resolve | <60 min | 7 min | MET |
