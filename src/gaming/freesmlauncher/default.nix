{
  inputs,
  pkgs,
  username,
  homeDirectory,
  ...
}: {
  environment.systemPackages = [
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
  ];

  home-manager.users.${username} = {config, ...}: {
    home.file.".local/share/FreesmLauncher/themes".source = config.lib.file.mkOutOfStoreSymlink "${homeDirectory}/.local/share/PrismLauncher/themes";
  };
}
