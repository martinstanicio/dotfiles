{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.bat.enable {
    home-manager.sharedModules = [
      {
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
          noctalia.settings.theme.templates.community_ids = ["bat"];
        };
      }
    ];
  };

  options.features.bat.enable = lib.mkOption {
    default = false;
    description = "Enable bat (a cat clone with syntax highlighting and git integration).";
    type = lib.types.bool;
  };
}
