{username, ...}: {
  programs.gamemode = {
    enable = true;
    enableRenice = true;
  };

  users.users.${username}.extraGroups = ["gamemode"];
}
