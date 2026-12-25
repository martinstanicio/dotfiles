{ inputs, ... }: {
  flake-file.inputs.umbriel = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:noctalia-dev/umbriel";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      let
        browser = osConfig.features.browser.resolved;
        terminal = osConfig.features.terminal.resolved;
      in
      {
        imports = [
          inputs.umbriel.homeModules.default
        ];

        config = lib.mkIf osConfig.features.noctalia.umbriel.enable {
          programs = {
            noctalia.settings.theme.templates.builtin_ids = [ "umbriel" ];
            umbriel = {
              enable = true;
              settings = {
                appearance.prefer_no_csd = true;

                general = {
                  show_cheatsheet = false;
                  xwayland = true;
                };

                input = {
                  focus.follows_mouse = "sloppy";
                  touchpad = {
                    disable_while_typing = true;
                    natural_scroll = true;
                    tap = true;
                  };
                };

                keybinds = {
                  "Mod+B" = lib.mkIf (browser.command != null) "spawn ${browser.command}";
                  "Mod+E" = lib.mkIf osConfig.features.noctalia.luciole.enable "spawn luciole";
                  "Mod+P" = lib.mkIf osConfig.features.mirror.enable "spawn wl-present mirror";
                  "Mod+T" = lib.mkIf (terminal.command != null) "spawn ${terminal.command}";
                  "Mod+X" = lib.mkIf osConfig.features.keepassxc.enable "spawn keepassxc";
                  "Mod+Y" = lib.mkIf (
                    terminal.execPrefix != null && osConfig.features.yazi.enable
                  ) "spawn ${terminal.execPrefix} yazi";
                  "Mod+Z" = lib.mkIf osConfig.features.zapfast.enable "spawn zapfast";

                  "Alt+Print" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg screenshot-window";
                  "Alt+Tab" = lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg window-switcher";
                  "Ctrl+Print" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg screenshot-fullscreen";
                  "Mod+Alt+L" = lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg session lock";
                  "Mod+C" = lib.mkIf osConfig.features.noctalia.shell.enable (
                    if osConfig.features.noctalia.shell.color-picker.enable then
                      "spawn noctalia msg plugin oldirtty/color_picker:service all pick"
                    else
                      "spawn noctalia msg color-pick"
                  );
                  "Mod+Comma" = lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg settings-toggle";
                  "Mod+D" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg panel-toggle control-center notifications";
                  "Mod+S" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg panel-toggle control-center";
                  "Mod+Shift+C" = lib.mkIf (
                    osConfig.features.noctalia.shell.enable && osConfig.features.noctalia.shell.color-picker.enable
                  ) "spawn noctalia msg panel-toggle oldirtty/color_picker:panel";
                  "Mod+Space" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg panel-toggle launcher";
                  "Mod+V" =
                    lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg panel-toggle clipboard";
                  "Print" = lib.mkIf osConfig.features.noctalia.shell.enable "spawn noctalia msg screenshot-region";

                  "XF86AudioLowerVolume" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg volume-down";
                    allow_when_locked = true;
                  };
                  "XF86AudioMicMute" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg mic-mute";
                    allow_when_locked = true;
                    repeat = false;
                  };
                  "XF86AudioMute" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg volume-mute";
                    allow_when_locked = true;
                    repeat = false;
                  };
                  "XF86AudioNext" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg media next";
                    allow_when_locked = true;
                  };
                  "XF86AudioPlay" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg media toggle";
                    allow_when_locked = true;
                    repeat = false;
                  };
                  "XF86AudioPrev" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg media previous";
                    allow_when_locked = true;
                  };
                  "XF86AudioRaiseVolume" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg volume-up";
                    allow_when_locked = true;
                  };
                  "XF86AudioStop" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg media stop";
                    allow_when_locked = true;
                    repeat = false;
                  };
                  "XF86MonBrightnessDown" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg brightness-down";
                    allow_when_locked = true;
                  };
                  "XF86MonBrightnessUp" = lib.mkIf osConfig.features.noctalia.shell.enable {
                    action = "spawn noctalia msg brightness-up";
                    allow_when_locked = true;
                  };

                  "Mod+O" = {
                    action = "overview-toggle";
                    repeat = false;
                  };
                  "Mod+Q" = {
                    action = "window-close";
                    repeat = false;
                  };

                  "Mod+Down" = "workspace-next";
                  "Mod+End" = "column-focus-last";
                  "Mod+H" = "window-focus-left";
                  "Mod+Home" = "column-focus-first";
                  "Mod+I" = "window-focus-up";
                  "Mod+J" = "workspace-next";
                  "Mod+K" = "workspace-previous";
                  "Mod+L" = "window-focus-right";
                  "Mod+Left" = "window-focus-left";
                  "Mod+Page_Down" = "window-focus-down";
                  "Mod+Page_Up" = "window-focus-up";
                  "Mod+Right" = "window-focus-right";
                  "Mod+U" = "window-focus-down";
                  "Mod+Up" = "workspace-previous";

                  "Mod+Ctrl+Down" = "column-move-to-workspace-next";
                  "Mod+Ctrl+End" = "column-move-to-last";
                  "Mod+Ctrl+H" = "column-move-left";
                  "Mod+Ctrl+Home" = "column-move-to-first";
                  "Mod+Ctrl+I" = "window-move-up";
                  "Mod+Ctrl+J" = "column-move-to-workspace-next";
                  "Mod+Ctrl+K" = "column-move-to-workspace-previous";
                  "Mod+Ctrl+L" = "column-move-right";
                  "Mod+Ctrl+Left" = "column-move-left";
                  "Mod+Ctrl+Page_Down" = "window-move-down";
                  "Mod+Ctrl+Page_Up" = "window-move-up";
                  "Mod+Ctrl+Right" = "column-move-right";
                  "Mod+Ctrl+U" = "window-move-down";
                  "Mod+Ctrl+Up" = "column-move-to-workspace-previous";

                  "Mod+Shift+Down" = "output-focus-down";
                  "Mod+Shift+H" = "output-focus-left";
                  "Mod+Shift+J" = "output-focus-down";
                  "Mod+Shift+K" = "output-focus-up";
                  "Mod+Shift+L" = "output-focus-right";
                  "Mod+Shift+Left" = "output-focus-left";
                  "Mod+Shift+Right" = "output-focus-right";
                  "Mod+Shift+Up" = "output-focus-up";

                  "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";
                  "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
                  "Mod+Shift+Ctrl+J" = "column-move-to-output-down";
                  "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
                  "Mod+Shift+Ctrl+L" = "column-move-to-output-right";
                  "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
                  "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
                  "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";

                  "Mod+Shift+I" = "workspace-move-up";
                  "Mod+Shift+Page_Down" = "workspace-move-down";
                  "Mod+Shift+Page_Up" = "workspace-move-up";
                  "Mod+Shift+U" = "workspace-move-down";

                  "Mod+1" = "workspace-switch 1";
                  "Mod+2" = "workspace-switch 2";
                  "Mod+3" = "workspace-switch 3";
                  "Mod+4" = "workspace-switch 4";
                  "Mod+5" = "workspace-switch 5";
                  "Mod+6" = "workspace-switch 6";
                  "Mod+7" = "workspace-switch 7";
                  "Mod+8" = "workspace-switch 8";
                  "Mod+9" = "workspace-switch 9";

                  "Mod+Ctrl+1" = "column-move-to-workspace 1";
                  "Mod+Ctrl+2" = "column-move-to-workspace 2";
                  "Mod+Ctrl+3" = "column-move-to-workspace 3";
                  "Mod+Ctrl+4" = "column-move-to-workspace 4";
                  "Mod+Ctrl+5" = "column-move-to-workspace 5";
                  "Mod+Ctrl+6" = "column-move-to-workspace 6";
                  "Mod+Ctrl+7" = "column-move-to-workspace 7";
                  "Mod+Ctrl+8" = "column-move-to-workspace 8";
                  "Mod+Ctrl+9" = "column-move-to-workspace 9";

                  "Mod+Ctrl+Shift+WheelDown" = "column-move-right";
                  "Mod+Ctrl+Shift+WheelUp" = "column-move-left";
                  "Mod+Ctrl+WheelDown" = {
                    action = "column-move-to-workspace-next";
                    cooldown_ms = 150;
                  };
                  "Mod+Ctrl+WheelLeft" = "column-move-left";
                  "Mod+Ctrl+WheelRight" = "column-move-right";
                  "Mod+Ctrl+WheelUp" = {
                    action = "column-move-to-workspace-previous";
                    cooldown_ms = 150;
                  };
                  "Mod+Shift+WheelDown" = "window-focus-right";
                  "Mod+Shift+WheelUp" = "window-focus-left";
                  "Mod+WheelDown" = {
                    action = "workspace-next";
                    cooldown_ms = 150;
                  };
                  "Mod+WheelLeft" = "window-focus-left";
                  "Mod+WheelRight" = "window-focus-right";
                  "Mod+WheelUp" = {
                    action = "workspace-previous";
                    cooldown_ms = 150;
                  };

                  "Mod+BracketLeft" = "window-consume-or-expel-left";
                  "Mod+BracketRight" = "window-consume-or-expel-right";
                  "Mod+Ctrl+C" = "column-center";
                  "Mod+Ctrl+Shift+R" = "window-cycle-secondary-extent";
                  "Mod+Equal" = "window-modify-primary-extent +0.1";
                  "Mod+F" = {
                    action = "window-toggle-maximize";
                    repeat = false;
                  };
                  "Mod+M" = {
                    action = "window-toggle-maximize-to-edges";
                    repeat = false;
                  };
                  "Mod+Minus" = "window-modify-primary-extent -0.1";
                  "Mod+N" = {
                    action = "window-toggle-floating";
                    repeat = false;
                  };
                  "Mod+R" = "window-cycle-primary-extent";
                  "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1";
                  "Mod+Shift+F" = {
                    action = "window-toggle-fullscreen";
                    repeat = false;
                  };
                  "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
                  "Mod+Shift+R" = "window-cycle-primary-extent-back";
                  "Mod+Shift+V" = {
                    action = "window-focus-switch-floating";
                    repeat = false;
                  };
                  "Mod+W" = {
                    action = "column-toggle-tabbed";
                    repeat = false;
                  };

                  "Ctrl+Alt+Delete" = "session-quit";
                  "F1" = {
                    action = "cheatsheet-toggle";
                    repeat = false;
                  };
                  "Mod+Escape" = {
                    action = "shortcuts-inhibit-toggle";
                    allow_when_inhibited = true;
                    repeat = false;
                  };
                  "Mod+Shift+E" = "session-quit";
                  "Mod+Shift+P" = "dpms-off";
                };

                layout = {
                  extent_presets = [
                    (1.0 / 3)
                    0.5
                    (2.0 / 3)
                  ];
                  scrolling.default_extent_fraction = 0.5;
                };
              };
            };
          };
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        imports = [
          inputs.umbriel.nixosModules.default
        ];

        config = lib.mkIf config.features.noctalia.umbriel.enable {
          programs.umbriel.enable = true;
        };

        options.features.noctalia.umbriel.enable = lib.mkOption {
          default = false;
          description = "Enable Umbriel (Wayland compositor built on wlroots).";
          type = lib.types.bool;
        };
      };
  };
}
