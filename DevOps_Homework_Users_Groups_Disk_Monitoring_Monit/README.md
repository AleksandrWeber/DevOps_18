# DevOps Homework: Users, Groups, Disk Monitoring & Monit

## Task 1. Users and Groups

### 1. Create users and groups

- Created users: `dev1`, `dev2`, `dev3`.
- Created groups: `developers`, `webmasters`.
- Added all three users to the `developers` group.
- Added `dev3` to the supplementary group `webmasters`.
- Set `developers` as the primary group for all three users.
- Created home directories under `/home`.

### 2. Backup user

- Created user `backupdev`.
- Cloned the contents of `/home/dev1` into `/home/backupdev`.
- Updated ownership of the copied files to `backupdev:developers`.

### 3. Project directory permissions

Created `/home/web_project` with:
- Owner: `root`
- Group: `developers`
- Permissions: `2770`
- Setgid bit enabled to preserve group ownership for new files and directories.

### 4. Append-only log file

Created `/home/my.log` and enabled the Linux append-only attribute using `chattr +a`.

This prevents ordinary modification or deletion while allowing new data to be appended.

## Task 2. Disk Monitoring

Created the Bash script:

`/usr/local/bin/disk_monitor.sh`

The script:
- Checks disk usage of the root filesystem `/`.
- Accepts a configurable usage threshold as a command-line argument.
- Writes a warning to `/var/log/disk.log` when usage exceeds the threshold.

Configured a root cron job to execute the script every five minutes:

```bash
*/5 * * * * /usr/local/bin/disk_monitor.sh 80
```

Tested the script manually with a threshold of `1%` to verify warning logging.

## Task 3. Monit for Nginx

Configured Monit to monitor the Nginx process and check HTTP availability on localhost port `80`.

Configuration file:

`/etc/monit/conf-available/nginx`

Enabled the configuration using a symbolic link in:

`/etc/monit/conf-enabled/nginx`

Monitoring configuration:

```text
check process nginx with pidfile /run/nginx.pid
    start program = "/usr/bin/systemctl start nginx"
    stop program  = "/usr/bin/systemctl stop nginx"
    if failed host 127.0.0.1 port 80 protocol http then restart
    if 7 restarts within 7 cycles then timeout
```

Enabled the Monit web interface on localhost port `2812`.

Verified that:
- Monit configuration syntax is valid.
- Nginx process status is `OK`.
- Nginx is actively monitored.
- HTTP port `80` responds successfully.
- Monit web interface is accessible at `http://127.0.0.1:2812`.

## Screenshots

All screenshots are stored in the `screenshots/` directory.

### Task 1 — Users and Groups

1. `01-users-created.png`
2. `02-groups-created.png`
3. `03-users-group-membership.png`
4. `04-default-developers-group.png`
5. `05-home-directories.png`
6. `06-backupdev-home-clone.png`
7. `07-web-project-permissions.png`
8. `08-my-log-append-only.png`

### Task 2 — Disk Monitoring

9. `09-crontab-disk-monitor.png`
10. `10-disk-monitor-script-run.png`
11. `11-disk-log-content.png`

### Task 3 — Monit for Nginx

12. `12-monit-nginx-config.png`
13. `13-monit-status.png`
14. `14-monit-web-interface.png`

## Environment

- OS: Ubuntu 26.04.1 LTS
- Architecture: ARM64
- Shell: Bash
- Web server: Nginx
- Monitoring: Monit
- Automation: Cron

**Status:** All three tasks completed and verified.


