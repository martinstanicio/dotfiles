_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.noctalia.shell.screen-recorder.enable {
        programs.noctalia = {
          extraPackages = with pkgs; [
            slurp
          ];
          settings = {
            control_center.shortcuts = [
              { type = "noctalia/screen_recorder:toggle"; }
            ];
            plugins.enabled = [ "noctalia/screen_recorder" ];
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.noctalia.shell.screen-recorder.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              "Videos/Recordings"
            ];
          });

          programs.gpu-screen-recorder.enable = true;
        };

        options.features.noctalia.shell.screen-recorder.enable = lib.mkOption {
          default = false;
          description = "Enable the screen_recorder plugin for Noctalia Shell.";
          type = lib.types.bool;
        };
      };
  };
}
