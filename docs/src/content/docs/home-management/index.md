---
title: How home directory is handled
description: Home management explained.
---


All files in the directory set with `config.this.home` are automatically symlinked to the users home directory.<br>

## **Example**


```nix
{
  this.home = ./../../home;
}
```

This means all files in `home/` (in the flakes root) will end up in the users home directory.<br>


<br>

## **Create files with Nix**

Users can also create files using Nix expressions.<br>


## **Example**

```nix
{
  file.".hushlogin" = ''
    # 🦆 says ⮞ The mere presence of this file in the home directory disables the system copyright notice, the date and time of the last login, the message of the day as well as other information that may otherwise appear on login.
  '';  
}  
```

<br>

```nix

```

<br>
