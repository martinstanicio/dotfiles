{
  lib,
  pkgs,
  username,
  ...
}: {
  home-manager.users.${username}.programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhs;
    argvSettings = {
      enable-crash-reporter = false;
      password-store = lib.mkDefault "gnome-libsecret";
    };
  };

  services.gnome.gnome-keyring.enable = lib.mkDefault true;
}
