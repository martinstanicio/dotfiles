{username, ...}: {
  home-manager.users.${username}.programs.onlyoffice = {
    enable = true;
    settings = {
      UITheme = "theme-contrast-dark";
      editorWindowMode = true;
      titlebar = "custom";
    };
  };
}
