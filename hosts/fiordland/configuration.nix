_: {
  features = {
    brave-origin.enable = true;
    clipboard.enable = true;
    fonts.enable = true;
    keepassxc.enable = true;
    kitty.enable = true;
    network.enable = true;
    noctalia.shell = {
      battery-threshold.enable = false;
      displays."0x024B" = {
        height = 768.0;
        width = 1366.0;
      };
    };
    sway.enable = true;
    swaylock.enable = true;
  };

  home-manager.sharedModules = [
    {
      programs = {
        noctalia.settings = {
          backdrop.enabled = false;
          shell = {
            animation.enabled = false;
            corner_radius_scale = 0.0;
          };
        };

        umbriel.settings = {
          animation.enabled = false;
          appearance = {
            blur = {
              client_requests = false;
              enabled = false;
            };
            corner_radius = 0;
          };
          overview.background_blur = false;
        };
      };
    }
  ];
}
