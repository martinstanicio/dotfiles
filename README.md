# Dotfiles

NixOS & Home Manager configuration with `disko` and `preservation`.

## Setup

### 1. User password (preservation)

Hosts with `features.preservation.enable = true` use `users.mutableUsers = false` and read each normal user's password hash from `/persist/passwords/user`.

Create the hashed password file before rebuilding (or under `/mnt/persist/passwords/user` during a fresh install):

```bash
sudo install -d -m 700 /persist/passwords
mkpasswd -m yescrypt | sudo tee /persist/passwords/user > /dev/null
sudo chmod 600 /persist/passwords/user
```

*(On a fresh installer ISO without `mkpasswd`, replace `mkpasswd -m yescrypt` with `nix-shell -p mkpasswd --run "mkpasswd -m yescrypt"`.)*

Verify the file is non-empty and starts with `$y$`:

```bash
sudo head -c 4 /persist/passwords/user; echo
```

### 2. Rebuild

```bash
sudo nixos-rebuild switch --flake .#<host>
```

### Changing passwords later

Re-run the `mkpasswd` command above to overwrite `/persist/passwords/user`, then rebuild (or reboot).
