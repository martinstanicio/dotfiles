_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.noctalia.shell.ambient-sounds.enable {
        programs.noctalia = {
          extraPackages = with pkgs; [
            coreutils
            mpv
            procps
            socat
            wireplumber
          ];
          settings = {
            control_center.shortcuts = [
              { type = "reaperhound/ambient-sounds:toggle"; }
            ];
            plugins.enabled = [ "reaperhound/ambient-sounds" ];
          };
        };
      };

    nixos.default = { lib, ... }: {
      options.features.noctalia.shell.ambient-sounds.enable = lib.mkOption {
        default = false;
        description = "Enable the ambient-sounds plugin for Noctalia Shell.";
        type = lib.types.bool;
      };
    };
  };
}
