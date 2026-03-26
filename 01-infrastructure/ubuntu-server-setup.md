# Ubuntu Server 22.04 Setup — NOC-Ubuntu

**Role:** Monitored target (simulates a production Linux server)  
**OS:** Ubuntu Server 22.04.4 LTS  
**IP:** 192.168.56.11 (Host-only adapter)

---

## 1. VirtualBox VM Creation

Open VirtualBox and click **New**.

| Setting   | Value                         |
|-----------|-------------------------------|
| Name      | NOC-Ubuntu                    |
| Type      | Linux                         |
| Version   | Ubuntu (64-bit)               |
| RAM       | 1024 MB                       |
| Disk      | 20 GB — Dynamically allocated |

### Additional Settings (right-click VM → Settings)

| Tab                 | Setting     | Value             |
|---------------------|-------------|-------------------|
| Network → Adapter 1 | Attached to | Host-only Adapter |
| Network → Adapter 2 | Attached to | NAT               |
| Storage             | Empty DVD   | Ubuntu ISO file   |

---

## 2. Ubuntu Server Installation

Start the VM. It boots into the text-based Ubuntu installer.

| Installer Screen   | Selection                                      |
|--------------------|------------------------------------------------|
| Language           | English                                        |
| Keyboard           | English (US) → Done                            |
| Type of install    | Ubuntu Server → Done                           |
| Network            | Auto-detected → Done                           |
| Proxy              | Leave blank → Done                             |
| Mirror             | Leave default → Done                           |
| Storage            | Use entire disk → Done → Continue              |

### Profile Setup

| Field       | Value           |
|-------------|-----------------|
| Your name   | NOC Admin       |
| Server name | noc-ubuntu      |
| Username    | nocadmin        |
| Password    | NOClab@2025!    |

- **OpenSSH server:** YES — press Space to tick, then Done
- **Featured snaps:** None needed → Done

Wait for installation to complete. Press **Enter** when prompted to reboot.

---

## 3. First Commands After Boot

Log in with `nocadmin` / `NOClab@2025!`, then run:

```bash
# Update and upgrade all packages
sudo apt update && sudo apt upgrade -y

# Install useful network tools
sudo apt install -y net-tools curl wget

# Find this VM's IP address on the Host-only adapter
ip addr show

# Look for a line like: inet 192.168.56.11/24
# Write this IP down — you need it for Zabbix host config
```

---

## 4. Zabbix Agent 2 Installation

The Zabbix agent sends metrics from this VM to the NOC-Zabbix monitoring server.

```bash
# Download the Zabbix 6.4 repository package
wget https://repo.zabbix.com/zabbix/6.4/ubuntu/pool/main/z/zabbix-release/zabbix-release_6.4-1+ubuntu22.04_all.deb

# Register the repository
sudo dpkg -i zabbix-release_6.4-1+ubuntu22.04_all.deb

# Refresh the package list
sudo apt update

# Install agent only (not the full server)
sudo apt install -y zabbix-agent2
```

---

## 5. Configure the Zabbix Agent

Open the agent configuration file:

```bash
sudo nano /etc/zabbix/zabbix_agent2.conf
```

Find and update these three lines (use Ctrl+W to search inside nano):

| Find this line             | Change it to                          |
|----------------------------|---------------------------------------|
| `Server=127.0.0.1`         | `Server=192.168.56.102`                |
| `ServerActive=127.0.0.1`   | `ServerActive=192.168.56.102`          |
| `Hostname=Zabbix server`   | `Hostname=NOC-Ubuntu`                 |

> Replace `192.168.56.102` with your actual NOC-Zabbix IP if different.

Save and exit: **Ctrl+X → Y → Enter**

---

## 6. Start and Enable the Agent

```bash
# Restart the agent to apply config changes
sudo systemctl restart zabbix-agent2

# Enable it to start automatically on boot
sudo systemctl enable zabbix-agent2

# Verify it is running
sudo systemctl status zabbix-agent2
```

Expected output includes: `Active: active (running)`

---

## 7. Verify Agent is Listening

```bash
# Confirm agent is listening on port 10050
ss -tlnp | grep 10050
```

Expected output:
```
LISTEN  0  128  0.0.0.0:10050  0.0.0.0:*  users:(("zabbix_agent2",...))
```

---

## 8. Connectivity Test

From the NOC-Zabbix VM, verify the agent is reachable:

```bash
nc -zv 192.168.56.101 10050
```

Expected output: `Connection to 192.168.56.11 10050 port [tcp] succeeded`

---

## Verification Checklist

- [ ] VM boots to Ubuntu Server login prompt
- [ ] Host-only adapter has IP in `192.168.56.102` range
- [ ] System updated with `apt update && apt upgrade`
- [ ] `zabbix-agent2` installed and configured
- [ ] Config file: `Server` and `ServerActive` point to NOC-Zabbix IP
- [ ] Config file: `Hostname` set to `NOC-Ubuntu`
- [ ] Agent service status: **active (running)**
- [ ] Port 10050 reachable from NOC-Zabbix VM
- [ ] Host appears in Zabbix with green ZBX icon (confirmed after Phase 2)
