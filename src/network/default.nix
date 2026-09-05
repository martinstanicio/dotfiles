{username, ...}: {
  networking.networkmanager = {
    enable = true;
    wifi.powersave = true;
  };

  users.users.${username}.extraGroups = ["networkmanager"];
}
