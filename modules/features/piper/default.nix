_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.piper.enable {
        programs.noctalia.settings.theme.templates.builtin_ids = [ "gtk3" ];
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        config = lib.mkIf config.features.piper.enable {
          environment.systemPackages = with pkgs; [
            piper
          ];

          services.ratbagd.enable = true;
        };

        options.features.piper.enable = lib.mkOption {
          default = false;
          description = "Enable Piper (GTK application to configure gaming mice via ratbagd).";
          type = lib.types.bool;
        };
      };
  };
}
