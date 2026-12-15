_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.zoxide.enable {
        home.shellAliases.cd = "z";

        programs.zoxide = {
          enable = true;
          enableBashIntegration = osConfig.features.bash.enable;
          enableFishIntegration = osConfig.features.fish.enable;
          enableNushellIntegration = osConfig.features.nushell.enable;
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.zoxide.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/zoxide"
              ];
            }
          );
        };

        options.features.zoxide.enable = lib.mkOption {
          default = false;
          description = "Enable zoxide (a smarter cd command).";
          type = lib.types.bool;
        };
      };
  };
}
