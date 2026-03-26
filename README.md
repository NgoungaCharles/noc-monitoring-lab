# NOC Infrastructure Monitoring Lab

> A fully documented Network Operations Center lab environment
> demonstrating infrastructure monitoring, incident management,
> and ITSM-based response workflows.

## Technologies
- Zabbix 6.4 (monitoring — comparable to SolarWinds)
- Windows Server 2022 + Ubuntu Server 22.04
- MySQL 8.0 (Zabbix database backend)
- Freshservice (ITSM — comparable to ServiceNow)
- PowerShell & Bash (scripting and automation)
- VirtualBox (virtualisation platform)

## Incidents handled
| ID | Severity | Description | TTD | TTR |
|---|---|---|---|---|
| INC-001 | HIGH | CPU spike > 90% on WinServer | 2 min | 7 min |
| INC-002 | HIGH | SSH service down on Ubuntu | 1 min | 4 min |
| INC-003 | HIGH | Disk usage > 91% on Ubuntu | 3 min | 12 min |
| INC-004 | DISASTER | Host unreachable WinServer | 2 min | 6 min |
| INC-005 | AVERAGE | Memory pressure on Ubuntu | 4 min | 11 min |
|INC-006  | AVERAGE | Number of installed packages has been changed | 120 min |

## Repository structure
```
noc-monitoring-lab/
├── 01-infrastructure/    VM setup guides
├── 02-zabbix-setup/      Install, config, alert thresholds
├── 03-incidents/          6 full incident reports with RCA
├── 04-scripts/           PowerShell + Bash automation scripts
└── 05-screenshots/       Zabbix dashboard, alerts, reports
```

## Skills demonstrated
- Infrastructure monitoring and threshold management
- Incident detection, categorisation, and prioritisation (P1-P3)
- ITSM ticketing aligned with ITIL incident management
- Root cause analysis (RCA) documentation
- SLA tracking and NOC performance reporting
- Windows Server 2022 and Linux administration
- PowerShell and Bash scripting

## Start here
Follow the setup guides in order:
1. [Windows Server setup](01-infrastructure/windows-server-setup.md)
2. [Ubuntu Server setup](01-infrastructure/ubuntu-server-setup.md)
3. [Zabbix installation](02-zabbix-setup/zabbix-install.md)
