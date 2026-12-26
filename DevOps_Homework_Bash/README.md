# DevOps Homework — Bash Scripting & Systemd Service

## Overview

This homework covers fundamental Bash scripting concepts and practical Linux service management using Systemd.

**Environment:**
- OS: Ubuntu 26.04.1 LTS (ARM64)
- Shell: Bash
- Virtualization: UTM
- User: `oleksandr`
- Hostname: `ubuntu22`

---

# Part 1. Bash Scripting

Nine Bash scripting exercises were completed to practice basic shell scripting, variables, conditions, loops, file operations, arrays, and error handling.

| No. | Exercise | Script | Description |
|---|---|---|---|
| 1 | Hello World | `hello.sh` | Display a simple message |
| 2 | User Input | `greeting.sh` | Read user input and display a greeting |
| 3 | Conditional Statements | `age_check.sh` | Check age using `if/else` |
| 4 | Looping | `numbers.sh` | Display numbers from 1 to 10 using a loop |
| 5 | File Operations | `copy_file.sh` | Copy files using command-line arguments |
| 6 | String Manipulation | `string_length.sh` | Calculate string length |
| 7 | Command Line Arguments | `arguments.sh` | Work with script arguments and positional parameters |
| 8 | Arrays | `arrays.sh` | Create, access, and display array elements |
| 9 | Error Handling | `error_handling.sh` | Check file existence before copying |

### Results

All nine exercises were executed and tested successfully.

---

# Part 2. Systemd Service

## Objective

Create a Bash script that monitors a directory for new files, displays their contents, and renames them by adding the `.back` extension.

Configure a Systemd user service to manage the monitoring script.

## 1. Install Dependencies

Installed `inotify-tools`:

```bash
sudo apt update
sudo apt install inotify-tools -y
```

Verified installation:

```bash
which inotifywait
```

## 2. Create Monitoring Directory

```bash
mkdir -p ~/watch
```

## 3. Create Monitoring Script

File: `~/watch_directory.sh`

The script uses `inotifywait` to monitor the directory for new files.

Main operations:
- Detect newly created files.
- Display the file name.
- Read and display file contents using `cat`.
- Rename the file by appending `.back` using `mv`.

## 4. Configure Systemd Service

Service file:

`~/.config/systemd/user/watch-directory.service`

Configuration:

```ini
[Unit]
Description=Watch Directory Service

[Service]
ExecStart=/home/oleksandr/watch_directory.sh
Restart=always
RestartSec=5

[Install]
WantedBy=default.target
```

## 5. Start and Enable Service

Reload Systemd configuration:

```bash
systemctl --user daemon-reload
```

Start the service:

```bash
systemctl --user start watch-directory.service
```

Enable automatic startup:

```bash
systemctl --user enable watch-directory.service
```

## 6. Verification

Service status:

```bash
systemctl --user status watch-directory.service
```

Expected state:

`Active: active (running)`

Check service logs:

```bash
journalctl --user -u watch-directory.service -n 20 --no-pager
```

Verify automatic startup configuration:

```bash
systemctl --user is-enabled watch-directory.service
```

Expected output:

`enabled`

## 7. Functional Test

Created test files:

```bash
echo "Systemd service test!" > ~/watch/service-test.txt
echo "Hello from Ubuntu!" > ~/watch/final-test.txt
```

The service successfully detected the new files, displayed their contents, and renamed them by appending `.back`.

Expected results:

- `service-test.txt.back`
- `final-test.txt.back`

---

# Screenshots

All screenshots are stored directly in the homework directory.

## Part 1 — Bash Scripting

| No. | Screenshot | Description |
|---|---|---|
| 01 | `01-hello-world.png` | Hello World script |
| 02 | `02-user-input.png` | User input |
| 03 | `03-conditional-statements.png` | Conditional statements |
| 04 | `04-looping.png` | For loop |
| 05 | `05-file-operations.png` | File copying |
| 06 | `06-string-manipulation.png` | String length |
| 07 | `07-command-line-arguments.png` | Command-line arguments |
| 08 | `08-arrays.png` | Bash arrays |
| 09 | `09-error-handling.png` | Error handling |

## Part 2 — Systemd Service

| No. | Screenshot | Description |
|---|---|---|
| 10 | `10-directory-monitoring.png` | File detection, content display, and renaming |
| 11 | `11-systemd-status.png` | Systemd service status |
| 12 | `12-systemd-journal.png` | Systemd service logs |
| 13 | `13-systemd-enabled.png` | Service autostart configuration |

---

# Conclusion

Successfully completed all nine Bash scripting exercises and configured a Systemd user service for directory monitoring.

Verified:
- Bash script execution.
- Conditional statements and error handling.
- File operations and arrays.
- Directory monitoring using `inotifywait`.
- Automatic file processing and renaming.
- Systemd service startup and runtime status.
- Service logs and autostart configuration.
