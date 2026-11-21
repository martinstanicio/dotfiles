{
  homeDirectory,
  hostname,
  ...
}: {
  environment.shellAliases.nrs = "nh os switch -H ${hostname} ~/dotfiles";

  programs.nh = {
    enable = true;
    flake = "${homeDirectory}/dotfiles";
  };
}
