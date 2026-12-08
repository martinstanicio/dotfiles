_: {
  features = {
    brave-origin.enable = true;
    clipboard.enable = true;
    fonts.enable = true;
    keepassxc.enable = true;
    kitty.enable = true;
    network.enable = true;
    noctalia = {
      enable = true;
      shell = {
        battery-threshold.enable = false;
        displays."0x024B" = {
          height = 768.0;
          width = 1366.0;
        };
      };
    };
  };

  home-manager.sharedModules = [
    {
      programs = {
        noctalia.settings = {
          backdrop.enabled = false;
          bar.default.compositor_blur = false;
          lockscreen.blur_intensity = 0.0;
          shell = {
            animation.enabled = false;
            corner_radius_scale = 0.0;
            panel = {
              shadow = false;
              transparency_mode = "solid";
            };
            popup_shadows = false;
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
            shadow.enabled = false;
          };
          overview = {
            background_blur = false;
            workspace_wallpaper = false;
          };
        };
      };
    }
  ];
}
