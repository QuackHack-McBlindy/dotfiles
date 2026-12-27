---
title: Add new host
description: Installing a new fresh host into the flake.
---

# **Quick Start**

This is done in three simple steps: <br>

<br>

## **1**

Create host directory & default.nix with a host template<br>

```bash
cd dotfiles
mkdir -p hosts/<HOSTNAME>
touch hosts/<HOSTNAME>/default.nix
```



## **2**

Open the host file and fill in the host configuration:<br>

```bash
nano hosts/<HOSTNAME>/default.nix
```


<br>

Push the changes with git.
<br>

## **3**


**Build automated, offline USB installer**

```bash
nix run github:QuackHack-McBlindy/nixos-anytime -- \
  --user "pungkula" \
  --host <hostname> \
  --flake "github:QuackHack-McBlindy/dotfiles" \
  --secret-path "/var/lib/sops-nix/age.age" \
  --secret-file "/var/lib/sops-nix/age.age"
```

<br>

**Flash the USB**

<br>


```bash
# dd result to flash drive (replace sdX)
$ sudo dd if="$(readlink -f ./result/iso/*.iso)" of=/dev/sdX bs=4M status=progress oflag=sync
```

<br>

## **4**

Insert the USB in your host and boot from the USB. <br>
Let it work until it powers down.<br>
Remove the USB from the USB port and boot your system, you are done. <br>
