{
  username,
  homeDirectory,
  ...
}: {
  home-manager.users.${username}.programs.zapzap = {
    enable = true;
    settings = {
      notification = {
        app = false;
        donation_message = true;
        show_msg = false;
        show_name = false;
        show_photo = false;
        sound = false;
      };

      onboarding = {
        initial_setup_completed = true;
      };

      permissions = {
        "auto_grant\\camera" = true;
        "auto_grant\\camera_microphone" = true;
        "auto_grant\\microphone" = true;
        "auto_grant\\screen_contents" = true;
        "auto_grant\\screen_contents_audio" = true;
      };

      system = {
        confirm_on_close = false;
        download_path = "${homeDirectory}/Downloads";
        interface_language = "system";
        menubar = false;
        notificationCounter = true;
        quit_in_close = false;
        sidebar = false;
        spellCheckers = false;
        start_background = true;
        start_system = false;
        tray_icon = true;
        tray_theme = "symbolic_light";
        wayland = false;
      };

      website = {
        open_page = false;
      };
    };
  };
}
