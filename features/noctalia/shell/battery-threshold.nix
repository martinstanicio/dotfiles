_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.noctalia.shell.battery-threshold.enable {
        programs.noctalia = {
          extraPackages = with pkgs; [
            coreutils
          ];
          settings = {
            bar.default.end = [ "battery" ];
            plugin_settings."damian-ds7/battery-threshold".panel_placement = "attached";
            plugins.enabled = [ "damian-ds7/battery-threshold" ];
            widget.battery.actions.right = "panel-toggle damian-ds7/battery-threshold:panel";
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.noctalia.shell.battery-threshold.enable {
          services.udev.extraRules = ''
            ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT*", RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys$devpath/charge_control_end_threshold", RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys$devpath/charge_control_end_threshold"
          '';

          users.groups.battery_ctl.members = normalUsers;
        };

        options.features.noctalia.shell.battery-threshold.enable = lib.mkOption {
          default = false;
          description = "Enable the battery-threshold plugin for Noctalia Shell.";
          type = lib.types.bool;
        };
      };
  };
}
