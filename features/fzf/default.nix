{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fzf.enable {
        programs.fzf = {
          enable = true;
          enableBashIntegration = osConfig.features.bash.enable;
          enableFishIntegration = osConfig.features.fish.enable;
        };
      };

    nixos.default = { lib, ... }: {
      options.features.fzf.enable = lib.mkOption {
        default = false;
        description = "Enable fzf (command-line fuzzy finder).";
        type = lib.types.bool;
      };
    };
  };
}
