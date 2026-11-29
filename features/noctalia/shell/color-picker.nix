{
  config,
  lib,
  pkgs,
  ...
}: {
  config =
    lib.mkIf config.features.noctalia-shell-color-picker.enable
    {
      home-manager.sharedModules = [
        {
          programs.noctalia = {
            extraPackages = with pkgs; [
              grim
              hyprpicker
              slurp
            ];
            settings.plugins.enabled = ["oldirtty/color_picker"];
          };
        }
      ];
    };

  options.features.noctalia-shell-color-picker.enable = lib.mkOption {
    default = false;
    description = "Enable the color_picker plugin for Noctalia Shell.";
    type = lib.types.bool;
  };
}
