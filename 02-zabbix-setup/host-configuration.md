# Host Configuration — Adding Servers to Zabbix

This document covers how NOC-WinServer and NOC-Ubuntu were added to Zabbix for monitoring. Both hosts use pre-built Zabbix templates that automatically configure hundreds of metrics, triggers, and graphs — no manual item creation required.

---

## Prerequisites

Before adding hosts, confirm:
- Zabbix agent is installed and running on both VMs (see `../01-infrastructure/`)
- Both VMs are reachable from NOC-Zabbix on TCP port 10050
- You are logged in to the Zabbix web interface at `http://192.168.56.102/zabbix`

---

## Adding NOC-WinServer (Windows Server 2022)

Navigate to: **Configuration → Hosts → Create Host** (top right)

### Host tab

| Field       | Value                  |
|-------------|------------------------|
| Host name   | NOC-WinServer          |
| Groups      | Create new: `NOC-Lab`  |

Under **Interfaces**, click **Add** → select **Agent**:

| Field | Value            |
|-------|------------------|
| IP    | 192.168.56.101    |
| Port  | 10050            |

### Templates tab

1. Click the **Templates** field
2. Type `Windows` in the search box
3. Select: **Windows by Zabbix agent**
4. Click **Add**

### Save

Click the blue **Add** button at the bottom of the page.

---

## Adding NOC-Ubuntu (Ubuntu Server 22.04)

Navigate to: **Configuration → Hosts → Create Host**

### Host tab

| Field       | Value         |
|-------------|---------------|
| Host name   | NOC-Ubuntu    |
| Groups      | NOC-Lab       |

Under **Interfaces**, click **Add** → select **Agent**:

| Field | Value            |
|-------|------------------|
| IP    | 192.168.56.101    |
| Port  | 10050            |

### Templates tab

1. Click the **Templates** field
2. Type `Linux` in the search box
3. Select: **Linux by Zabbix agent**
4. Click **Add**

### Save

Click the blue **Add** button.

---

## Verifying Monitoring is Active

After saving both hosts, navigate to: **Monitoring → Hosts**

Wait 2–3 minutes, then refresh the page. Look for the **ZBX** status icon next to each host.

| Icon color | Meaning                                      |
|------------|----------------------------------------------|
| 🟢 Green   | Agent is responding — monitoring is active   |
| 🔴 Red     | Agent unreachable — check IP, port, firewall |
| Grey       | Still connecting — wait and refresh          |

Both hosts should show a green **ZBX** icon. At this point, Zabbix is actively collecting CPU, memory, disk, network, and service metrics from both servers.

---

## What the Templates Collect

### Windows by Zabbix agent — key metrics

| Metric | Description |
|--------|-------------|
| CPU utilization | Overall CPU % across all cores |
| Available memory | Free RAM in bytes and % |
| Disk space usage | Used % per drive |
| Network interface traffic | Inbound/outbound bytes per second |
| Windows service states | Status of critical services |
| System uptime | Time since last boot |

### Linux by Zabbix agent — key metrics

| Metric | Description |
|--------|-------------|
| CPU utilization | Overall CPU % (user, system, wait) |
| Available memory | Free + cached RAM |
| Filesystem usage | Used % per mount point |
| Network interface traffic | Bytes/packets in and out |
| SSH service availability | Port 22 reachability check |
| System load average | 1, 5, 15 minute load |

---

## Viewing Live Data

To confirm data is flowing:

1. Go to **Monitoring → Hosts**
2. Click the **Graphs** link next to NOC-WinServer or NOC-Ubuntu
3. Select **CPU utilization** — you should see a live graph updating every 30–60 seconds

---

## Verification Checklist

- [ ] NOC-WinServer added with template: Windows by Zabbix agent
- [ ] NOC-Ubuntu added with template: Linux by Zabbix agent
- [ ] Both hosts show green ZBX icon in Monitoring → Hosts
- [ ] Live graphs visible for CPU on both hosts
- [ ] No "Not supported" items on either host
