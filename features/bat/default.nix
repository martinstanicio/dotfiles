{
  lib,
  pkgs,
  ...
}: let
  default = false;
  description = "Enable bat (a cat clone with syntax highlighting and git integration).";
  type = lib.types.bool;
in {
  config.home-manager.sharedModules = [
    ({
      config,
      osConfig,
      ...
    }: {
      config = lib.mkIf config.features.bat.enable {
        home.shellAliases = {
          cat = "bat";
          diff = "batdiff";
          grep = "batgrep";
          man = "batman";
        };

        programs.bat = {
          enable = true;
          extraPackages = with pkgs.bat-extras; [
            batdiff
            batgrep
            batman
          ];
        };
      };

      options.features.bat.enable = lib.mkOption {
        default = osConfig.features.bat.enable;
        inherit description type;
      };
    })
  ];

  options.features.bat.enable = lib.mkOption {inherit default description type;};
}
