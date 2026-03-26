# File: 03-incidents/INC-005-Memory-Pressure.md

# INC-005 — Memory Pressure: NOC-Ubuntu

| Field | Detail |
|---|---|
| Incident ID | INC-005 |
| Date | 2026-03-26 |
| Severity | AVERAGE (P3) |
| Affected host | NOC-Ubuntu |
| Alert source | Zabbix 6.4 |
| Status | Resolved |

## Timeline
| Time | Action |
|---|---|
| 12:30 | stress tool executed to consume 800MB RAM |
| 12:33| 	Zabbix trigger fires — Memory usage critical |
| 12:35 | 	Ticket INC-005 opened in ITSM |
| 12:36 | SSH to host — stress process identified |
| 12:38 | 	stress process completed (timeout reached) |
| 12:40 | Alert clears — ticket resolved |

## Root cause
Memory stress test script executed as part of lab simulation.

## SLA
| Metric | Target | Actual | Status |
|---|---|---|---|
| Time to detect | <5 min | 4 min | MET |
| Time to resolve | <60 min | 11 min | MET |