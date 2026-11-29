{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.zoxide.enable {
    home-manager.sharedModules = [
      {
        programs.zoxide = {
          enable = true;
          enableBashIntegration = config.features.bash.enable;
          enableFishIntegration = config.features.fish.enable;
        };
      }
    ];
  };

  options.features.zoxide.enable = lib.mkOption {
    default = false;
    description = "Enable zoxide (a smarter cd command).";
    type = lib.types.bool;
  };
}
