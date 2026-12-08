_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.swaylock.enable {
        programs.swaylock = {
          enable = true;
          settings = {
            color = "000000";
            ignore-empty-password = true;
            indicator-caps-lock = true;
            show-failed-attempts = true;
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.swaylock.enable {
          security.pam.services.swaylock = { };
        };

        options.features.swaylock.enable = lib.mkOption {
          default = false;
          description = "Enable Swaylock (Wayland screen locker).";
          type = lib.types.bool;
        };
      };
  };
}
