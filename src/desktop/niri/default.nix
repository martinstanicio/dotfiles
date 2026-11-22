{
  pkgs,
  username,
  homeDirectory,
  ...
}: {
  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];

  home-manager.users.${username} = {config, ...}: {
    home.file.".config/niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${homeDirectory}/dotfiles/src/desktop/niri/config.kdl";
  };

  programs = {
    niri.enable = true;
    xwayland.enable = true;
  };

  systemd.user.tmpfiles.rules = [
    "f ${homeDirectory}/.config/niri/noctalia.kdl 0644 - - -"
  ];
}
