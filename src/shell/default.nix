{hostname, ...}: {
  environment.shellAliases = {
    la = "ls -A";
    ll = "ls -lha";
    ls = "ls --color=auto";
    nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#${hostname}";
  };
}
