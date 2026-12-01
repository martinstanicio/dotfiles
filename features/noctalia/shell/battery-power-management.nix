{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.noctalia.shell.battery-power-management.enable {
        programs.noctalia = {
          extraPackages = with pkgs; [
            power-profiles-daemon
            upower
          ];
          settings = {
            bar.default.end = [ "widget" ];
            plugin_settings."piero-93/battery-power-management" = {
              battery_device = "BAT1";
              show_balanced_icon = true;
            };
            plugins.enabled = [ "piero-93/battery-power-management" ];
            widget.widget.type = "piero-93/battery-power-management:widget";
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
        config = lib.mkIf config.features.noctalia.shell.battery-power-management.enable {
          services = {
            power-profiles-daemon.enable = true;
            udev.extraRules = ''
              ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT*", RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys$devpath/charge_control_end_threshold", RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys$devpath/charge_control_end_threshold"
              ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT*", TEST=="charge_control_start_threshold", RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys$devpath/charge_control_start_threshold", RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys$devpath/charge_control_start_threshold"
            '';
            upower.enable = true;
          };

          users.groups.battery_ctl.members = normalUsers;
        };

        options.features.noctalia.shell.battery-power-management.enable = lib.mkOption {
          default = false;
          description = "Enable the battery-power-management plugin for Noctalia Shell.";
          type = lib.types.bool;
        };
      };
  };
}
