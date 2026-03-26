# Zabbix 6.4 Server Installation — NOC-Zabbix

**VM:** NOC-Zabbix  
**OS:** Ubuntu Server 22.04 LTS  
**IP:** 192.168.56.102 (Host-only adapter)  
**Components installed:** Zabbix Server, Web Frontend, Agent, MySQL 8.0

---

## 1. Install Zabbix Packages

Log in to the NOC-Zabbix VM and run the following in order:

```bash
# Download the Zabbix 6.4 repository package
wget https://repo.zabbix.com/zabbix/6.4/ubuntu/pool/main/z/zabbix-release/zabbix-release_6.4-1+ubuntu22.04_all.deb

# Register the Zabbix repository
sudo dpkg -i zabbix-release_6.4-1+ubuntu22.04_all.deb

# Refresh the package list
sudo apt update

# Install Zabbix server, web frontend, agent, and Apache
sudo apt install -y zabbix-server-mysql zabbix-frontend-php \
  zabbix-apache-conf zabbix-sql-scripts zabbix-agent

# Install MySQL database server
sudo apt install -y mysql-server
```

---

## 2. Create the Zabbix Database

Start MySQL and create the database and user:

```bash
sudo systemctl start mysql
sudo mysql
```

You are now at the `mysql>` prompt. Run each line and press Enter:

```sql
CREATE DATABASE zabbix CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;

CREATE USER 'zabbix'@'localhost' IDENTIFIED BY 'ZabbixDB@2025!';

GRANT ALL PRIVILEGES ON zabbix.* TO 'zabbix'@'localhost';

SET GLOBAL log_bin_trust_function_creators = 1;

QUIT;
```

---

## 3. Import the Zabbix Schema

This imports the default database structure. It takes 2–3 minutes — do not interrupt it.

```bash
zcat /usr/share/zabbix-sql-scripts/mysql/server.sql.gz | \
  sudo mysql --default-character-set=utf8mb4 -uzabbix -p zabbix
```

When prompted: enter password `ZabbixDB@2025!`

After the import completes, disable the trust setting:

```bash
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 0;"
```

---

## 4. Configure the Zabbix Server

Edit the server configuration file to set the database password:

```bash
sudo nano /etc/zabbix/zabbix_server.conf
```

Find the line `DBPassword=` and change it to:

```
DBPassword=ZabbixDB@2025!
```

Save and exit: **Ctrl+X → Y → Enter**

---

## 5. Start and Enable Services

```bash
# Start all required services
sudo systemctl restart zabbix-server zabbix-agent apache2

# Enable them to start automatically on boot
sudo systemctl enable zabbix-server zabbix-agent apache2

# Verify Zabbix server is running
sudo systemctl status zabbix-server
```

Expected output includes: `Active: active (running)`

### Check the Zabbix log for errors

```bash
sudo tail -20 /var/log/zabbix/zabbix_server.log
```

A healthy log shows lines like:
```
Starting Zabbix Server. Zabbix 6.4.x ...
server #0 started [main process]
```

---

## 6. Complete the Web Setup Wizard

On your **host laptop browser** (not inside any VM), navigate to:

```
http://192.168.56.102/zabbix
```

> Replace with your actual NOC-Zabbix IP if different.

Work through the wizard:

| Step | Action |
|------|--------|
| 1 — Prerequisites | All items should show green checkmarks → Next |
| 2 — Database connection | See values below → Next |
| 3 — Server details | Name: `NOC-Lab` → Next |
| 4 — Summary | Review → Next |
| 5 — Finish | Click Finish |

### Step 2 — Database Connection Values

| Field         | Value           |
|---------------|-----------------|
| Database type | MySQL           |
| Database host | localhost        |
| Database port | 0               |
| Database name | zabbix          |
| User          | zabbix          |
| Password      | ZabbixDB@2025!  |

---

## 7. First Login

After the wizard completes, you are redirected to the login page.

| Field    | Value  |
|----------|--------|
| Username | Admin  |
| Password | zabbix |

> **Important:** Change this password after first login. Go to: User menu (top right) → Profile → Change password.

---

## Verification Checklist

- [ ] Zabbix server service: **active (running)**
- [ ] Zabbix agent service: **active (running)**
- [ ] Apache2 service: **active (running)**
- [ ] Web wizard completed without errors
- [ ] Login to Zabbix dashboard successful
- [ ] Dashboard shows "No problems" (before hosts are added)
