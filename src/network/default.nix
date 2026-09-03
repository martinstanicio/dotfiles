{
  username,
  hostname,
  ...
}: {
  networking = {
    hostName = hostname;
    networkmanager = {
      enable = true;
      wifi.powersave = true;
    };
  };

  users.users.${username}.extraGroups = ["networkmanager"];
}
