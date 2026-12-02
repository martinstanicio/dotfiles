{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.kitty.enable {
        programs = {
          kitty = {
            enable = true;
            enableGitIntegration = osConfig.features.git.enable;
            shellIntegration = {
              enableBashIntegration = osConfig.features.bash.enable;
              enableFishIntegration = osConfig.features.fish.enable;
            };
          };
          noctalia.settings.theme.templates.builtin_ids = [ "kitty" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.kitty.enable = lib.mkOption {
        default = false;
        description = "Enable Kitty (GPU-accelerated terminal emulator).";
        type = lib.types.bool;
      };
    };
  };
}
