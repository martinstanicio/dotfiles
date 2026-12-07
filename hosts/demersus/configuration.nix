_:
let
  clock-settings = {
    background = false;
  };
  login-box-settings = {
    show_caps_lock = true;
    show_keyboard_layout = true;
    show_login_button = false;
    show_media = true;
    show_session_buttons = true;
    show_unlock_hint = false;
    show_weather = false;
  };
in
{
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
    noctalia.enable = true;
    onlyoffice.enable = true;
    plymouth.enable = true;
    qemu.enable = true;
    rustdesk.enable = true;
    spotify.enable = true;
    vesktop.enable = true;
    vscode.enable = true;
    zapfast.enable = true;
    zen-browser.enable = true;
  };

  home-manager.sharedModules = [
    {
      programs = {
        noctalia.settings.lockscreen_widgets = {
          enabled = true;
          widget = {
            "clock@eDP-1" = {
              box_height = 128.0;
              box_width = 296.0;
              cx = 872.5;
              cy = 251.0;
              output = "eDP-1";
              placement_height = 982.0;
              placement_width = 1745.0;
              settings = clock-settings;
              type = "clock";
            };
            "clock@HDMI-A-1" = {
              box_height = 128.0;
              box_width = 296.0;
              cx = 960.0;
              cy = 276.0;
              output = "HDMI-A-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              settings = clock-settings;
              type = "clock";
            };
            "login-box@eDP-1" = {
              box_height = 196.0;
              box_width = 810.0;
              cx = 872.5;
              cy = 745.0;
              output = "eDP-1";
              placement_height = 982.0;
              placement_width = 1745.0;
              settings = login-box-settings;
              type = "login_box";
            };
            "login-box@HDMI-A-1" = {
              box_height = 196.0;
              box_width = 810.0;
              cx = 960.0;
              cy = 898.0;
              output = "HDMI-A-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              settings = login-box-settings;
              type = "login_box";
            };
          };
          widget_order = [
            "clock@eDP-1"
            "clock@HDMI-A-1"
            "login-box@eDP-1"
            "login-box@HDMI-A-1"
          ];
        };

        umbriel.settings.output = {
          "eDP-1".vrr = "always";
          "HDMI-A-1".mode = "1920x1080@74.986";
        };
      };
    }
  ];
}
