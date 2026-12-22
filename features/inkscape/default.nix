_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.inkscape.enable {
        home.packages = with pkgs; [
          inkscape
        ];
        programs.noctalia.settings.theme.templates.community_ids = [ "inkscape" ];
      };

    nixos.default = { lib, ... }: {
      options.features.inkscape.enable = lib.mkOption {
        default = false;
        description = "Enable Inkscape (vector graphics editor).";
        type = lib.types.bool;
      };
    };
  };
}
