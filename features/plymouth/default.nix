{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.plymouth.enable {
        boot = {
          consoleLogLevel = 0;
          kernelParams = [
            "boot.shell_on_fail"
            "quiet"
            "rd.systemd.show_status=auto"
            "splash"
            "udev.log_priority=3"
          ];
          plymouth = {
            enable = true;
            theme = "bgrt";
          };
        };
      };

      options.features.plymouth.enable = lib.mkOption {
        default = false;
        description = "Enable Plymouth (graphical boot splash screen).";
        type = lib.types.bool;
      };
    };
}
