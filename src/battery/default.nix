{
  pkgs,
  username,
  ...
}: {
  services = {
    power-profiles-daemon.enable = true;
    udev.extraRules = ''
      ACTION=="add|change", \
        SUBSYSTEM=="power_supply", \
        KERNEL=="BAT*", \
        RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys$devpath/charge_control_end_threshold", \
        RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys$devpath/charge_control_end_threshold"
    '';
    upower.enable = true;
  };

  users = {
    groups.battery_ctl = {};

    users.${username}.extraGroups = ["battery_ctl"];
  };
}
