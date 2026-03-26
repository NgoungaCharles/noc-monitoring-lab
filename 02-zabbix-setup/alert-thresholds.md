# Alert Thresholds — Zabbix Trigger Configuration

This document records the monitoring thresholds configured in Zabbix for both hosts. These triggers define the conditions under which an alert is raised and an incident must be logged. All thresholds are aligned with standard NOC SLA requirements.

---

## How to Verify Triggers Are Active

In the Zabbix web interface:

1. Go to **Configuration → Hosts**
2. Click the host name (e.g., NOC-WinServer)
3. Click the **Triggers** tab
4. Confirm each trigger below is listed and shows **Enabled**

---

## Active Triggers — NOC-WinServer (Windows)

| Trigger Name | Condition | Severity | Duration Before Alert |
|---|---|---|---|
| High CPU utilization | CPU > 85% | **HIGH** | 5 minutes sustained |
| High memory utilization | Available memory < 20% | **AVERAGE** | Immediate |
| Disk space is critically low | Filesystem used > 85% | **HIGH** | Immediate |
| Unavailable by ICMP ping | Host not responding to ping | **HIGH** | 3 checks failed |
| Host is unreachable | No agent data received | **DISASTER** | 5 minutes |

---

## Active Triggers — NOC-Ubuntu (Linux)

| Trigger Name | Condition | Severity | Duration Before Alert |
|---|---|---|---|
| High CPU utilization | CPU > 85% | **HIGH** | 5 minutes sustained |
| High memory utilization | Available memory < 20% | **AVERAGE** | Immediate |
| Disk space is critically low | Filesystem / used > 85% | **HIGH** | Immediate |
| SSH service is not available | Port 22 not responding | **HIGH** | Immediate |
| Host is unreachable | No agent data received | **DISASTER** | 5 minutes |

---

## Severity Reference

Zabbix uses a 5-level severity scale. The levels used in this lab map to ITIL priority definitions:

| Zabbix Severity | Colour | ITIL Priority | Description |
|---|---|---|---|
| DISASTER | 🔴 Red | P1 — Critical | Service completely down, immediate response required |
| HIGH | 🟠 Orange | P2 — High | Significant degradation, response within 30 minutes |
| AVERAGE | 🟡 Yellow | P3 — Medium | Performance impact, response within 4 hours |
| WARNING | 🔵 Blue | P4 — Low | Early warning, informational |
| INFORMATION | Grey | P5 | No action required |

---

## Threshold Rationale

**CPU > 85% for 5 minutes**  
A brief CPU spike (e.g., a batch job) is normal. Sustaining above 85% for 5 minutes indicates a runaway process or genuine overload requiring investigation.

**Memory < 20% available**  
Below 20% free memory, the OS begins using swap space, which causes significant performance degradation. Alert is immediate because memory exhaustion can escalate quickly.

**Disk > 85% used**  
Disk full events cause application crashes and service failures with no warning. Alerting at 85% gives time to clean up or expand storage before the issue becomes critical.

**SSH not responding (Ubuntu)**  
SSH is the primary remote administration channel for Linux servers. If SSH is down, the server is effectively unmanageable. This is the Linux equivalent of RDP becoming unavailable.

**Host unreachable — DISASTER**  
No agent communication means the host may be powered off, crashed, or network-isolated. This is the highest severity because impact is total and cause is unknown.

---

## Viewing Active Alerts

To see alerts as they fire:

- **Monitoring → Problems** — live view of all open alerts across all hosts
- **Monitoring → Dashboard** — graphical overview including problem count
- **Monitoring → Problems → History** — all past alerts including resolved ones

The Problems view is the primary screen a NOC engineer monitors during a shift.

---

## Verification Checklist

- [ ] All 5 triggers enabled on NOC-WinServer
- [ ] All 5 triggers enabled on NOC-Ubuntu
- [ ] Test alert visible in Monitoring → Problems after incident simulation
- [ ] Alert severity colours display correctly in dashboard
- [ ] Resolved alerts appear in Problems → History
