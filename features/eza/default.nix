{lib, ...}: let
  default = false;
  description = "Enable eza (a modern replacement for ls).";
  type = lib.types.bool;
in {
  config.home-manager.sharedModules = [
    ({
      config,
      osConfig,
      ...
    }: {
      config = lib.mkIf config.features.eza.enable {
        programs.eza = {
          enable = true;
          enableFishIntegration = osConfig.features.fish.enable;
          extraOptions = [
            "--classify"
            "--group-directories-first"
            "--no-quotes"
          ];
          git = true;
        };
      };

      options.features.eza.enable = lib.mkOption {
        default = osConfig.features.eza.enable;
        inherit description type;
      };
    })
  ];

  options.features.eza.enable = lib.mkOption {inherit default description type;};
}
