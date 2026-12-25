_: {
  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        ...
      }:
      let
        browser = osConfig.features.browser.resolved;
        mod = "Mod4";
        terminal = osConfig.features.terminal.resolved;
      in
      lib.mkIf osConfig.features.sway.enable {
        programs.noctalia.settings.theme.templates.builtin_ids = [ "sway" ];

        wayland.windowManager.sway = {
          enable = true;
          extraConfig = lib.mkIf osConfig.features.noctalia.shell.enable ''
            include ${config.xdg.configHome}/sway/noctalia
          '';
          xwayland = true;

          config = {
            bars = lib.mkIf osConfig.features.noctalia.shell.enable [ ];

            floating = {
              border = 2;
              titlebar = false;
            };

            focus.followMouse = "yes";

            input."type:touchpad" = {
              dwt = "enabled";
              natural_scroll = "enabled";
              tap = "enabled";
            };

            keybindings = {
              "${mod}+b" = lib.mkIf (browser.command != null) "exec ${browser.command}";
              "${mod}+e" = lib.mkIf osConfig.features.noctalia.luciole.enable "exec luciole";
              "${mod}+p" = lib.mkIf osConfig.features.mirror.enable "exec wl-present mirror";
              "${mod}+t" = lib.mkIf (terminal.command != null) "exec ${terminal.command}";
              "${mod}+x" = lib.mkIf osConfig.features.keepassxc.enable "exec keepassxc";
              "${mod}+y" = lib.mkIf (
                terminal.execPrefix != null && osConfig.features.yazi.enable
              ) "exec ${terminal.execPrefix} yazi";
              "${mod}+z" = lib.mkIf osConfig.features.zapfast.enable "exec zapfast";

              "Mod1+Print" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg screenshot-window";
              "Mod1+Tab" = lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg window-switcher";
              "Ctrl+Print" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg screenshot-fullscreen";
              "${mod}+Mod1+l" = lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg session lock";
              "${mod}+c" = lib.mkIf osConfig.features.noctalia.shell.enable (
                if osConfig.features.noctalia.shell.color-picker.enable then
                  "exec noctalia msg plugin oldirtty/color_picker:service all pick"
                else
                  "exec noctalia msg color-pick"
              );
              "${mod}+comma" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg settings-toggle";
              "${mod}+d" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg panel-toggle control-center notifications";
              "${mod}+s" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg panel-toggle control-center";
              "${mod}+Shift+c" = lib.mkIf (
                osConfig.features.noctalia.shell.enable && osConfig.features.noctalia.shell.color-picker.enable
              ) "exec noctalia msg panel-toggle oldirtty/color_picker:panel";
              "${mod}+space" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg panel-toggle launcher";
              "${mod}+v" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg panel-toggle clipboard";
              "Print" = lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg screenshot-region";

              "--locked XF86AudioLowerVolume" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg volume-down";
              "--locked --no-repeat XF86AudioMicMute" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg mic-mute";
              "--locked --no-repeat XF86AudioMute" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg volume-mute";
              "--locked XF86AudioNext" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg media next";
              "--locked --no-repeat XF86AudioPlay" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg media toggle";
              "--locked XF86AudioPrev" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg media previous";
              "--locked XF86AudioRaiseVolume" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg volume-up";
              "--locked --no-repeat XF86AudioStop" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg media stop";
              "--locked XF86MonBrightnessDown" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg brightness-down";
              "--locked XF86MonBrightnessUp" =
                lib.mkIf osConfig.features.noctalia.shell.enable "exec noctalia msg brightness-up";

              "--no-repeat ${mod}+q" = "kill";

              "${mod}+Down" = "workspace next";
              "${mod}+h" = "focus left";
              "${mod}+i" = "focus up";
              "${mod}+j" = "workspace next";
              "${mod}+k" = "workspace prev";
              "${mod}+l" = "focus right";
              "${mod}+Left" = "focus left";
              "${mod}+Page_Down" = "focus down";
              "${mod}+Page_Up" = "focus up";
              "${mod}+Right" = "focus right";
              "${mod}+u" = "focus down";
              "${mod}+Up" = "workspace prev";

              "${mod}+Ctrl+Down" = "move container to workspace next; workspace next";
              "${mod}+Ctrl+h" = "move left";
              "${mod}+Ctrl+i" = "move up";
              "${mod}+Ctrl+j" = "move container to workspace next; workspace next";
              "${mod}+Ctrl+k" = "move container to workspace prev; workspace prev";
              "${mod}+Ctrl+l" = "move right";
              "${mod}+Ctrl+Left" = "move left";
              "${mod}+Ctrl+Page_Down" = "move down";
              "${mod}+Ctrl+Page_Up" = "move up";
              "${mod}+Ctrl+Right" = "move right";
              "${mod}+Ctrl+u" = "move down";
              "${mod}+Ctrl+Up" = "move container to workspace prev; workspace prev";

              "${mod}+Shift+Down" = "focus output down";
              "${mod}+Shift+h" = "focus output left";
              "${mod}+Shift+j" = "focus output down";
              "${mod}+Shift+k" = "focus output up";
              "${mod}+Shift+l" = "focus output right";
              "${mod}+Shift+Left" = "focus output left";
              "${mod}+Shift+Right" = "focus output right";
              "${mod}+Shift+Up" = "focus output up";

              "${mod}+Shift+Ctrl+Down" = "move container to output down";
              "${mod}+Shift+Ctrl+h" = "move container to output left";
              "${mod}+Shift+Ctrl+j" = "move container to output down";
              "${mod}+Shift+Ctrl+k" = "move container to output up";
              "${mod}+Shift+Ctrl+l" = "move container to output right";
              "${mod}+Shift+Ctrl+Left" = "move container to output left";
              "${mod}+Shift+Ctrl+Right" = "move container to output right";
              "${mod}+Shift+Ctrl+Up" = "move container to output up";

              "${mod}+1" = "workspace number 1";
              "${mod}+2" = "workspace number 2";
              "${mod}+3" = "workspace number 3";
              "${mod}+4" = "workspace number 4";
              "${mod}+5" = "workspace number 5";
              "${mod}+6" = "workspace number 6";
              "${mod}+7" = "workspace number 7";
              "${mod}+8" = "workspace number 8";
              "${mod}+9" = "workspace number 9";

              "${mod}+Ctrl+1" = "move container to workspace number 1";
              "${mod}+Ctrl+2" = "move container to workspace number 2";
              "${mod}+Ctrl+3" = "move container to workspace number 3";
              "${mod}+Ctrl+4" = "move container to workspace number 4";
              "${mod}+Ctrl+5" = "move container to workspace number 5";
              "${mod}+Ctrl+6" = "move container to workspace number 6";
              "${mod}+Ctrl+7" = "move container to workspace number 7";
              "${mod}+Ctrl+8" = "move container to workspace number 8";
              "${mod}+Ctrl+9" = "move container to workspace number 9";

              "${mod}+bracketleft" = "split h";
              "${mod}+bracketright" = "split v";
              "${mod}+equal" = "resize grow width 10 ppt";
              "--no-repeat ${mod}+f" = "fullscreen toggle";
              "${mod}+minus" = "resize shrink width 10 ppt";
              "--no-repeat ${mod}+n" = "floating toggle";
              "${mod}+Shift+equal" = "resize grow height 10 ppt";
              "--no-repeat ${mod}+Shift+f" = "fullscreen toggle global";
              "${mod}+Shift+minus" = "resize shrink height 10 ppt";
              "--no-repeat ${mod}+Shift+v" = "focus mode_toggle";
              "--no-repeat ${mod}+w" = "layout toggle tabbed split";

              "Ctrl+Alt+Delete" = "exit";
              "${mod}+Shift+e" = "exit";
              "${mod}+Shift+p" = "output * power off";
            };

            modifier = mod;
            terminal = lib.mkIf (terminal.command != null) terminal.command;

            window = {
              border = 2;
              titlebar = false;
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
        config = lib.mkIf config.features.sway.enable {
          programs.sway = {
            enable = true;
            wrapperFeatures.gtk = true;
          };
        };

        options.features.sway.enable = lib.mkOption {
          default = false;
          description = "Enable Sway (i3-compatible Wayland compositor).";
          type = lib.types.bool;
        };
      };
  };
}
