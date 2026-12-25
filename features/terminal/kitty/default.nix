_: {
  features.terminal.available = [ "kitty" ];

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.terminal.kitty.enable {
        programs = {
          kitty = {
            enable = true;
            enableGitIntegration = osConfig.features.git.enable;
            extraConfig = lib.mkIf osConfig.features.noctalia.shell.enable "include themes/noctalia.conf";
            settings.window_padding_width = 10;
            shellIntegration = {
              enableBashIntegration = osConfig.features.bash.enable;
              enableFishIntegration = osConfig.features.fish.enable;
            };
          };
          noctalia.settings.theme.templates.builtin_ids = [ "kitty" ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf (config.features.terminal.default == "kitty") {
          features.terminal = {
            kitty.enable = lib.mkDefault true;
            resolved = {
              command = "kitty";
              execPrefix = "kitty";
            };
          };
        };

        options.features.terminal.kitty.enable = lib.mkOption {
          default = false;
          description = "Enable Kitty (GPU-accelerated terminal emulator).";
          type = lib.types.bool;
        };
      };
  };
}
