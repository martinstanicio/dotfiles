{hostname, ...}: {
  environment.shellAliases = {
    la = "ls -A";
    ll = "ls -la";
    ls = "ls --color=auto";
    nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#${hostname}";
  };
}
