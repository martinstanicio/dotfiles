{
  username,
  homeDirectory,
  ...
}: {
  home-manager.users.${username}.xdg = {
    cacheHome = "${homeDirectory}/.cache";
    configHome = "${homeDirectory}/.config";
    dataHome = "${homeDirectory}/.local/share";
    enable = true;
    stateHome = "${homeDirectory}/.local/state";
  };
}
