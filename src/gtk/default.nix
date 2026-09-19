{
  config,
  lib,
  pkgs,
  username,
  ...
}: let
  sansSerif = config.fonts.fontconfig.defaultFonts.sansSerif;
in {
  home-manager.users.${username}.gtk = {
    enable = true;

    font.name = lib.mkIf (builtins.length sansSerif > 0) (builtins.head sansSerif);

    gtk3.extraConfig = {
      "gtk-xft-hinting" = 1;
      "gtk-xft-antialias" = 1;
    };

    gtk4.extraConfig."gtk-hint-font-metrics" = 1;

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
}
