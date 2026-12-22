# Linux User Management and Nginx Setup

## Environment

- Operating System: Ubuntu 26.04.1 LTS
- Architecture: ARM64
- Initial hostname: `Linux-lab`
- New hostname: `ubuntu22`

## 1. Create a User

Created a new user named `bob`:

```bash
sudo adduser bob
```

## 2. Add the User to the Sudo Group

Added `bob` to the `sudo` group:

```bash
sudo usermod -aG sudo bob
```

Verified group membership:

```bash
groups bob
```

Output:

```text
bob : bob sudo users
```

## 3. Create a Hostname Change Script

Created the script `/home/bob/change-hostname.sh`:

```bash
#!/bin/bash

sudo hostnamectl set-hostname ubuntu22
```

Changed the file owner to `bob`:

```bash
sudo chown bob:bob /home/bob/change-hostname.sh
```

Set file permissions so that only the owner can read, write, and execute the script:

```bash
sudo chmod 700 /home/bob/change-hostname.sh
```

Verified the permissions:

```bash
sudo ls -l /home/bob/change-hostname.sh
```

Output:

```text
-rwx------ 1 bob bob 52 ... /home/bob/change-hostname.sh
```

## 4. Execute the Script and Reboot the System

Switched to the `bob` account:

```bash
su - bob
```

Executed the script:

```bash
./change-hostname.sh
```

Verified the hostname:

```bash
hostname
```

Output:

```text
ubuntu22
```

Rebooted the system and logged in as `bob`.

Verified the current user and hostname after reboot:

```bash
whoami
hostname
```

Output:

```text
bob
ubuntu22
```

## 5. Install and Verify Nginx

Updated the package lists:

```bash
sudo apt update
```

Installed Nginx:

```bash
sudo apt install nginx -y
```

Checked the Nginx service status:

```bash
sudo systemctl status nginx
```

Result: `active (running)`

The Nginx service is running and enabled.

## 6. Check Listening Network Ports

Installed the `net-tools` package:

```bash
sudo apt install net-tools -y
```

Listed listening network ports:

```bash
sudo netstat -tulpn
```

Nginx is listening on port `80` over both IPv4 and IPv6.

## 7. Verify the HTTP Response

Sent an HTTP HEAD request to the local Nginx server:

```bash
curl -I http://localhost
```

Output:

```text
HTTP/1.1 200 OK
Server: nginx/1.28.3 (Ubuntu)
```

The `200 OK` response confirms that the Nginx web server is responding successfully.

## Screenshots

Screenshots documenting all steps are available in the [`screenshots`](screenshots/) directory.


