{username, ...}: {
  home-manager.users.${username}.programs.vesktop = {
    enable = true;

    settings = {
      arRPC = true;
      clickTrayToShowHide = true;
      disableMinSize = true;
      discordBranch = "stable";
      minimizeToTray = true;
    };

    vencord.settings.enabledThemes = [
      "discord-system24.css"
    ];
  };
}
