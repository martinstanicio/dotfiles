{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.features.brave-origin.enable {
    home-manager.sharedModules = [
      {
        home.packages = with pkgs; [
          brave-origin
        ];
      }
    ];
  };

  options.features.brave-origin.enable = lib.mkOption {
    default = false;
    description = "Enable Brave Origin web browser.";
    type = lib.types.bool;
  };
}
