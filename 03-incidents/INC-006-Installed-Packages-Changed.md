# File: 03-incidents/INC-006-Installed-Packages-Changed.md

# INC-005 — Memory Pressure: NOC-Ubuntu

| Field | Detail |
|---|---|
| Incident ID | INC-006 |
| Date | 2026-03-26 |
| Severity | AVERAGE (P3) |
| Affected host | NOC-Ubuntu |
| Alert source | Zabbix 6.4 |
| Status | Resolved |

## Timeline
| Time | Action |
|---|---|
| 12:50 | sudo apt install -y stress executed on host |
| 12:53| 	Zabbix trigger fires — Installed packages count increased |
| 12:55 | 	Ticket INC-006 opened in ITSM |
| 12:56 | 	Verified installation in /var/log/dpkg.log |
| 12:58 | 	Alert acknowledged in Zabbix dashboard |
| 13:00 | Change confirmed as authorized — ticket resolved |

## Root cause
Manual installation of the stress utility for memory testing simulation.

## SLA
| Metric | Target | Actual | Status |
|---|---|---|---|
| Time to detect | <5 min | 6 min | MET |
| Time to resolve | <60 min | 12 min | MET |