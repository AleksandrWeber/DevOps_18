# Vagrant and Nginx Deployment

## Overview

This project demonstrates how to initialize and configure a Vagrant project using Ubuntu, provision a virtual machine, and install Nginx automatically.

Nginx is configured to listen on port **82** instead of the default port 80.

## Environment

- Host OS: macOS 15.7.4
- Host architecture: Apple Silicon (ARM64)
- Virtualization provider: VirtualBox 7.2.24
- Vagrant: 2.4.9
- Vagrant box: `bento/ubuntu-24.04`
- Guest OS: Ubuntu 24.04 LTS (ARM64)
- Web server: Nginx

## Project Configuration

The `Vagrantfile` configures:

1. An Ubuntu 24.04 virtual machine.
2. A public network using bridged networking.
3. Automatic Nginx installation through shell provisioning.
4. Nginx listening port modification from 80 to 82 using `sed`.
5. Nginx configuration validation with `nginx -t`.
6. Nginx service restart and automatic startup.

## Vagrantfile

```ruby
Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-24.04"

  # Public network
  config.vm.network "public_network"

  # Install Nginx and change its listening port to 82
  config.vm.provision "shell", inline: <<-SHELL
    apt-get update
    apt-get install -y nginx
    sed -i 's/listen 80 default_server;/listen 82 default_server;/g' /etc/nginx/sites-available/default
    sed -i 's/listen \[::\]:80 default_server;/listen [::]:82 default_server;/g' /etc/nginx/sites-available/default
    nginx -t
    systemctl restart nginx
    systemctl enable nginx
  SHELL
end
```

## Deployment

Initialize the project:

```bash
vagrant init bento/ubuntu-24.04
```

Start the virtual machine and run provisioning:

```bash
vagrant up
```

Check the Nginx listening port:

```bash
vagrant ssh -c "sudo ss -lntp | grep nginx"
```

Get the virtual machine IP address:

```bash
vagrant ssh -c "hostname -I"
```

## Verification

Nginx was successfully installed and configured to listen on port 82.

The service was verified using the browser at:

```text
http://192.168.8.104:82
```

The default **Welcome to nginx!** page was displayed successfully.

## Screenshots

- `04-nginx-port-82.png` — Nginx listening on port 82.
- `05-nginx-welcome.png` — Nginx welcome page in the browser.
- `06-vagrantfile-content.png` — Vagrantfile configuration.

## Result

The Vagrant project was successfully initialized and deployed.

A single Ubuntu virtual machine was started using VirtualBox. Nginx was installed automatically through Vagrant shell provisioning and configured to serve the default welcome page on port 82.

**Status: Completed and verified.**

