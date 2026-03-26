# Windows Server 2022 Setup — NOC-WinServer

**Role:** Monitored target (simulates a production Windows server)  
**OS:** Windows Server 2022 Standard (Desktop Experience)  
**IP:** 192.168.56.101 (Host-only adapter)

---

## 1. VirtualBox VM Creation

Open VirtualBox and click **New**.

| Setting   | Value                          |
|-----------|--------------------------------|
| Name      | NOC-WinServer                  |
| Type      | Microsoft Windows              |
| Version   | Windows 2022 (64-bit)          |
| RAM       | 2048 MB (4096 MB if 16 GB+ host)|
| Disk      | 50 GB — Dynamically allocated  |

### Additional Settings (right-click VM → Settings)

| Tab              | Setting                              | Value              |
|------------------|--------------------------------------|--------------------|
| System → Processor | CPUs                               | 2                  |
| Display          | Video Memory                         | 128 MB             |
| Network → Adapter 1 | Attached to                       | Host-only Adapter  |
| Network → Adapter 2 | Attached to                       | NAT                |
| Storage          | Empty DVD                            | Windows Server ISO |

---

## 2. Windows Server 2022 Installation

Start the VM. It boots into the Windows installer.

1. Language: **English** → Next
2. Click **Install Now**
3. Select: **Windows Server 2022 Standard (Desktop Experience)** ← GUI version
4. Accept the license agreement
5. Choose: **Custom install**
6. Select the disk shown → Next
7. Wait for installation to complete and VM to restart
8. Set Administrator password: `NOClab@2025!`

> After Windows boots, Server Manager opens automatically. You can close it.

---

## 3. Find and Record the VM IP Address

Open PowerShell and run:

```powershell
ipconfig
```

Look for the **Host-only** adapter entry — the IP starting with `192.168.56.101`. Write this down. It is used when configuring Zabbix host entries.

---

## 4. Zabbix Agent 2 Installation

The Zabbix agent runs on this VM and sends metrics to the NOC-Zabbix server.

Open **PowerShell as Administrator** (right-click Start → Windows PowerShell (Admin)):

```powershell
# Download the Zabbix Agent 2 MSI installer
Invoke-WebRequest -Uri "https://cdn.zabbix.com/zabbix/binaries/stable/6.4/6.4.0/zabbix_agent2-6.4.0-windows-amd64-openssl.msi" -OutFile "C:\zabbix_agent.msi"

# Install silently — replace [ZABBIX-IP] with your NOC-Zabbix VM IP
msiexec /i C:\zabbix_agent.msi /quiet SERVER=[ZABBIX-IP] SERVERACTIVE=[ZABBIX-IP] HOSTNAME=NOC-WinServer

# Start the agent service
Start-Service "Zabbix Agent 2"

# Set the service to start automatically on boot
Set-Service "Zabbix Agent 2" -StartupType Automatic
```

### Verify the service is running

```powershell
Get-Service "Zabbix Agent 2"
```

Expected output:
```
Status   Name               DisplayName
------   ----               -----------
Running  Zabbix Agent 2     Zabbix Agent 2
```

---

## 5. Windows Firewall Rule — Allow Zabbix Agent

The Zabbix server polls the agent on TCP port 10050. Open that port:

```powershell
New-NetFirewallRule `
  -DisplayName "Zabbix Agent" `
  -Direction Inbound `
  -Protocol TCP `
  -LocalPort 10050 `
  -Action Allow
```

### Verify the rule was created

```powershell
Get-NetFirewallRule -DisplayName "Zabbix Agent" | Select-Object DisplayName, Enabled, Direction
```

---

## 6. Connectivity Test

From the NOC-Zabbix VM, verify the agent is reachable on port 10050:

```bash
nc -zv 192.168.56.10 10050
```

Expected output: `Connection to 192.168.56.10 10050 port [tcp] succeeded`

---

## Verification Checklist

- [ ] VM boots to Windows Server 2022 Desktop
- [ ] Host-only adapter has IP in `192.168.56.101` range
- [ ] Zabbix Agent 2 service status: **Running**
- [ ] Firewall rule for TCP 10050: **Enabled**
- [ ] Port 10050 reachable from NOC-Zabbix VM
- [ ] Host appears in Zabbix with green ZBX icon (confirmed after Phase 2)
