_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.gtk.enable {
        home.packages = lib.optional osConfig.features.noctalia.shell.enable pkgs.adw-gtk3;

        programs.noctalia.settings.theme.templates.builtin_ids = [
          "gtk3"
          "gtk4"
        ];
      };

    nixos.default =
      {
        lib,
        ...
      }:
      {
        options.features.gtk.enable = lib.mkOption {
          default = false;
          description = "Enable GTK theming.";
          type = lib.types.bool;
        };
      };
  };
}
