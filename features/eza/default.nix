{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.eza.enable {
    home-manager.sharedModules = [
      {
        programs.eza = {
          enable = true;
          enableBashIntegration = config.features.bash.enable;
          enableFishIntegration = config.features.fish.enable;
          extraOptions = [
            "--classify"
            "--group-directories-first"
            "--no-quotes"
          ];
          git = true;
        };
      }
    ];
  };

  options.features.eza.enable = lib.mkOption {
    default = false;
    description = "Enable eza (a modern replacement for ls).";
    type = lib.types.bool;
  };
}
