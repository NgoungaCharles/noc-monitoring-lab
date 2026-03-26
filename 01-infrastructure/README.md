# 01 — Infrastructure Overview

This folder documents the virtual machine environment that forms the foundation of the NOC Monitoring Lab. Three VMs are deployed on VirtualBox, two of which are monitored targets and one is the monitoring server.

## Network Topology

All VMs use a dual-adapter configuration:
- **Adapter 1 (Host-only):** Allows VMs to communicate with each other and with the host laptop
- **Adapter 2 (NAT):** Allows VMs to reach the internet for package downloads

```
Host Laptop
    │
    ├── Host-only Network (192.168.56.0/24)
    │       ├── NOC-WinServer   192.168.56.103
    │       ├── NOC-Ubuntu      192.168.56.101
    │       └── NOC-Zabbix      192.168.56.102
    │
    └── NAT (internet access for all VMs)
```

> **Note:** Your IP addresses may differ. Replace the values above with the actual IPs from your `ip addr show` / `ipconfig` output and keep this table updated.

## VM Inventory

| VM Name        | Role                    | OS                        | RAM    | Disk  | IP Address      |
|----------------|-------------------------|---------------------------|--------|-------|-----------------|
| NOC-WinServer  | Monitored target        | Windows Server 2022 Std   | 2 GB   | 50 GB | 192.168.56.103   |
| NOC-Ubuntu     | Monitored target        | Ubuntu Server 24.04 LTS   | 1 GB   | 20 GB | 192.168.56.101   |
| NOC-Zabbix     | Monitoring server       | Ubuntu Server 24.04 LTS   | 2 GB   | 30 GB | 192.168.56.102   |

## Credentials

| VM             | Username       | Password        |
|----------------|----------------|-----------------|
| NOC-WinServer  | Administrator  | NOClab@2025!    |
| NOC-Ubuntu     | nocadmin       | NOClab@2025!    |
| NOC-Zabbix     | zabbixadmin    | NOClab@2025!    |

## Setup Guides

- [Windows Server 2022 Setup](windows-server-setup.md)
- [Ubuntu Server 24.04 Setup](ubuntu-server-setup.md)
