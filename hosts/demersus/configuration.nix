_: {
  features = {
    antigravity = {
      app.enable = true;
      cli.enable = true;
    };
    brave-origin.enable = true;
    clipboard.enable = true;
    development.enable = true;
    docker.enable = true;
    fonts.enable = true;
    gaming.enable = true;
    keepassxc.enable = true;
    kitty.enable = true;
    localsend.enable = true;
    mirror.enable = true;
    network.enable = true;
    noctalia = {
      enable = true;
      shell.displays."0x1521" = {
        height = 1080.0;
        width = 1920.0;
      };
    };
    onlyoffice.enable = true;
    plymouth.enable = true;
    quickemu.enable = true;
    rustdesk.enable = true;
    spotify.enable = true;
    vesktop.enable = true;
    vscode.enable = true;
    zapfast.enable = true;
    zen-browser.enable = true;
  };

  home-manager.sharedModules = [
    {
      programs.umbriel.settings.output."Chimei Innolux Corporation 0x1521 Unknown".vrr = "always";
    }
  ];
}
