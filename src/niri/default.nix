{
  pkgs,
  username,
  homeDirectory,
  ...
}: {
  environment.systemPackages = with pkgs; [
    niri
  ];

  home-manager.users.${username} = {config, ...}: {
    home.file.".config/niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${homeDirectory}/dotfiles/src/niri/config.kdl";
  };

  programs.niri.enable = true;
}
