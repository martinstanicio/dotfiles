default:
    @just --list

boot host="" *args:
    nixos-rebuild boot --flake .{{ if host != "" { "#" + host } else { "" } }} --sudo --ask-sudo-password {{ args }}

deploy host target="" *args:
    nixos-rebuild switch --flake .#{{ host }} --target-host {{ if target != "" { target } else { host } }} --sudo --ask-sudo-password {{ args }}

install host target="root@nixos-installer.local" *args:
    nix run .#install -- {{ host }} {{ target }} {{ args }}

switch host="" *args:
    nixos-rebuild switch --flake .{{ if host != "" { "#" + host } else { "" } }} --sudo --ask-sudo-password {{ args }}

test host="" *args:
    nixos-rebuild test --flake .{{ if host != "" { "#" + host } else { "" } }} --sudo --ask-sudo-password {{ args }}
