_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.btop.enable {
        programs = {
          btop = {
            enable = true;
            settings.color_theme = lib.mkIf osConfig.features.noctalia.shell.enable "noctalia";
          };
          noctalia.settings.theme.templates.builtin_ids = [ "btop" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.btop.enable = lib.mkOption {
        default = false;
        description = "Enable btop (resource monitor).";
        type = lib.types.bool;
      };
    };
  };
}
