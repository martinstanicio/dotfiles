{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.features.fzf.enable {
    home-manager.sharedModules = [
      {
        programs.fzf = {
          enable = true;
          enableBashIntegration = config.features.bash.enable;
          enableFishIntegration = config.features.fish.enable;
        };
      }
    ];
  };

  options.features.fzf.enable = lib.mkOption {
    default = false;
    description = "Enable fzf (command-line fuzzy finder).";
    type = lib.types.bool;
  };
}
