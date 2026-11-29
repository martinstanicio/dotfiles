{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.tealdeer.enable {
    home-manager.sharedModules = [
      {
        home.packages = [pkgs.tealdeer];
      }
    ];
  };

  options.features.tealdeer.enable = lib.mkOption {
    default = false;
    description = "Enable tealdeer (fast tldr client written in Rust).";
    type = lib.types.bool;
  };
}
