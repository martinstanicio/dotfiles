{
  config,
  pkgs,
  ...
}: let
  name = "Martín Stanicio";
  email = "martuytimo@gmail.com";
  username = "martin";
  homeDirectory = "/home/" + username;
in {
  home = {
    username = username;
    homeDirectory = homeDirectory;
    stateVersion = "26.05";

    file.".config/niri".source = config.lib.file.mkOutOfStoreSymlink homeDirectory + "/dotfiles/niri";
    file.".config/noctalia".source = config.lib.file.mkOutOfStoreSymlink homeDirectory + "/dotfiles/noctalia";
  };

  programs = {
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        user = {
          name = name;
          email = email;
        };
        gpg.format = "ssh";
        push.autoSetupRemote = true;
      };
      signing = {
        key = homeDirectory + "/.ssh/id_ed25519.pub";
        signByDefault = true;
      };
    };

    keepassxc.enable = true;

    onlyoffice = {
      enable = true;
      settings = {
        UITheme = "theme-contrast-dark";
        editorWindowMode = true;
        titlebar = "custom";
      };
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."*" = {
        ForwardAgent = false;
        AddKeysToAgent = "yes";
        Compression = false;
        ServerAliveInterval = 0;
        ServerAliveCountMax = 3;
        HashKnownHosts = false;
        UserKnownHostsFile = "~/.ssh/known_hosts";
        ControlMaster = "no";
        ControlPath = "~/.ssh/master-%r@%n:%p";
        ControlPersist = "no";
      };
    };

    vscode = {
      enable = true;
      package = pkgs.vscode.fhs;
      argvSettings = {
        enable-crash-reporter = false;
        password-store = "gnome-libsecret";
      };
    };

    zapzap = {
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
          download_path = homeDirectory + "/Downloads";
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
  };
}
