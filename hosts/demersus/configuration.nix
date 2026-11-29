{...}: {
  features = {
    antigravity.enable = true;
    brave-origin.enable = true;
    fonts.enable = true;
    keepassxc.enable = true;
    kitty.enable = true;
    network.enable = true;
    noctalia.enable = true;
    plymouth.enable = true;
    vscode.enable = true;
  };

  home-manager.sharedModules = [
    {
      programs.umbriel.settings.output = {
        "HDMI-A-1" = {
          mode = "1920x1080@74.986";
        };
        "eDP-1" = {
          scale = 1.1;
          vrr = "always";
        };
      };
    }
  ];
}
