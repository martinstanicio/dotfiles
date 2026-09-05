{
  inputs,
  pkgs,
  username,
  homeDirectory,
  ...
}: {
  environment.systemPackages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.hyprpicker
  ];

  home-manager.users.${username} = {config, ...}: {
    home.file.".config/noctalia/config.toml".source = config.lib.file.mkOutOfStoreSymlink "${homeDirectory}/dotfiles/src/desktop/noctalia/config.toml";
  };
}
