{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.noctalia.shell.color-picker.enable {
        programs.noctalia = {
          extraPackages = with pkgs; [
            grim
            hyprpicker
            slurp
          ];
          settings.plugins.enabled = [ "oldirtty/color_picker" ];
        };
      };

    nixos.default = { lib, ... }: {
      options.features.noctalia.shell.color-picker.enable = lib.mkOption {
        default = false;
        description = "Enable the color_picker plugin for Noctalia Shell.";
        type = lib.types.bool;
      };
    };
  };
}
