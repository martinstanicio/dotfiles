{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.bat.enable {
        home.shellAliases = {
          cat = "bat";
          diff = "batdiff";
          grep = "batgrep";
          man = "batman";
        };

        programs = {
          bat = {
            enable = true;
            extraPackages = with pkgs.bat-extras; [
              batdiff
              batgrep
              batman
            ];
          };
          noctalia.settings.theme.templates.community_ids = [ "bat" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.bat.enable = lib.mkOption {
        default = false;
        description = "Enable bat (a cat clone with syntax highlighting and git integration).";
        type = lib.types.bool;
      };
    };
  };
}
