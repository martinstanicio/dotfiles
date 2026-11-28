{lib, ...}: let
  default = false;
  description = "Enable fish (friendly interactive shell).";
  type = lib.types.bool;
in {
  config.home-manager.sharedModules = [
    ({
      config,
      osConfig,
      ...
    }: {
      config = lib.mkIf config.features.fish.enable {
        programs.fish = {
          enable = true;
          interactiveShellInit = ''
            set fish_greeting
          '';
        };
      };

      options.features.fish.enable = lib.mkOption {
        default = osConfig.features.fish.enable;
        inherit description type;
      };
    })
  ];

  options.features.fish.enable = lib.mkOption {inherit default description type;};
}
