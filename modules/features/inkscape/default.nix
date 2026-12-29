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

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.inkscape.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/inkscape"
              ];
            }
          );
        };

        options.features.inkscape.enable = lib.mkOption {
          default = false;
          description = "Enable Inkscape (vector graphics editor).";
          type = lib.types.bool;
        };
      };
  };
}
