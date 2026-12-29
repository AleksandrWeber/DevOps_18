# DevOps Homework: Bash Scripting and SSH Configuration

## Overview

This homework covers Bash scripting, Linux user management, SSH server configuration, and SSH debugging.

## 1. Bash Script — Number Guessing Game

Created `number_game.sh`, a Bash script that:

- Generates a random number between 1 and 100.
- Allows the player up to 5 attempts.
- Displays whether the guess is too high or too low.
- Displays a success message when the number is guessed.
- Reveals the correct number if all attempts are used.

### Script

The complete source code is available in [`number_game.sh`](number_game.sh).

### Execution screenshots

**Script source code**

![Number game script](screenshots/01-number-game-script.png)

**Game execution — attempts exhausted**

![Number game out of attempts](screenshots/02-number-game-out-of-attempts.png)

## 2. Linux User Management

Created a dedicated Linux user named `john` with a home directory:

```bash
sudo adduser john
```

Verified the user account and home directory.

![John user created](screenshots/03-john-user-created.png)

## 3. SSH Server Configuration — Port 2222

Configured a separate SSH server instance using:

`/etc/ssh/sshd_config_john`

Security settings:

- Port: `2222`
- Root login: disabled.
- Password authentication: disabled.
- Public key authentication: enabled.
- Access restricted to user `john`.

Configured the SSH public key in:

`/home/john/.ssh/authorized_keys`

Verified file ownership and permissions.

### Configuration and verification

![John authorized keys](screenshots/04-ssh-john-authorized-keys.png)

![John SSH configuration](screenshots/05-ssh-john-config-verified.png)

![SSH port 2222 listening](screenshots/06-ssh-john-port-2222-listening.png)

### Connection test

Successfully connected as `john` using SSH key authentication:

```bash
ssh -p 2222 -i ~/.ssh/id_ed25519_john john@192.168.64.2
```

![John SSH login success](screenshots/07-ssh-john-login-success.png)

## 4. SSH Debug Mode — Port 3333

Configured a separate SSH server instance using:

`/etc/ssh/sshd_config_debug`

Configuration:

- Port: `3333`
- Root login: disabled.
- Password authentication: enabled.
- Public key authentication: enabled.
- No `AllowUsers` restriction, allowing non-root accounts to authenticate.

Started the server in foreground debug mode:

```bash
sudo /usr/sbin/sshd -D -ddd -e -f /etc/ssh/sshd_config_debug
```

### Configuration and verification

![Debug SSH configuration](screenshots/08-ssh-debug-config-verified.png)

![Debug SSH server listening](screenshots/09-ssh-debug-server-listening.png)

### Password authentication test

Tested password-based authentication as user `john`:

```bash
ssh -p 3333 -o PreferredAuthentications=password -o PubkeyAuthentication=no john@192.168.64.2
```

The connection was successful. The debug log confirmed:

`Accepted password for john`

![Debug SSH password login](screenshots/10-ssh-debug-password-login.png)

![Debug SSH authentication log](screenshots/11-ssh-debug-auth-log.png)

## 5. SSH Services and Port Verification

Verified SSH listeners and tested the connections.

The configured SSH instances used:

| Port | Purpose | Authentication |
|---|---|---|
| 2222 | Restricted SSH server | SSH public key only |
| 3333 | Debug SSH server | Password or SSH key |
| 22 | Existing system SSH socket | Existing system configuration |

![Debug SSH listener verification](screenshots/12-ssh-debug-server-listening.png)

![SSH ports listening](screenshots/13-ssh-all-ports-listening.png)

![Final SSH connection test](screenshots/14-ssh-john-login-success-final.png)

## Conclusion

Successfully completed the Bash scripting and SSH configuration tasks.

Practical experience gained:

- Bash scripting and conditional logic.
- Linux user and directory permissions management.
- SSH key-based authentication.
- SSH server configuration using separate configuration files.
- Running SSH in debug mode.
- Testing SSH connections and verifying listening ports.

