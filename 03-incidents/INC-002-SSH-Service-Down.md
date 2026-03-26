# File: 03-incidents/INC-002-SSH-Service-Down.md

# INC-002 — SSH Service Down: NOC-Ubuntu

| Field | Detail |
|---|---|
| Incident ID | INC-002 |
| Date | 2026-03-26 |
| Severity | HIGH (P2) |
| Affected host | NOC-Ubuntu |
| Alert source | Zabbix 6.4 |
| Status | Resolved |

## Timeline
| Time | Action |
|---|---|
| 11:07 | SSH service manually stopped via systemctl |
| 11:10 | Zabbix trigger fires — alert in Problems dashboard "SSH service port not responding" |
| 11:11 | Ticket INC-002 opened in ITSM |
| 11:12 | RAccessed console — verified "inactive" status |
| 11:13 | Service restarted: sudo systemctl start ssh ssh.sockets |
| 11:15 | Alert clears — ticket resolved |

## Root cause
SSH service was manually stopped as part of a lab simulation.

## SLA
| Metric | Target | Actual | Status |
|---|---|---|---|
| Time to detect | <5 min | 2 min | MET |
| Time to resolve | <60 min | 4 min | MET |