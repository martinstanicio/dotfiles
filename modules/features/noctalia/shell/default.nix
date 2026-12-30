{ inputs, ... }: {
  flake-file.inputs = {
    noctalia = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/noctalia";
    };
    noctalia-community-plugins = {
      flake = false;
      url = "github:noctalia-dev/community-plugins";
    };
    noctalia-official-plugins = {
      flake = false;
      url = "github:noctalia-dev/official-plugins";
    };
  };

  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        ...
      }:
      let
        displays = osConfig.features.noctalia.shell.displays;
        settings.lockscreen_widgets = {
          clock.background = false;
          login_box = {
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = false;
            show_media = true;
            show_session_buttons = true;
            show_unlock_hint = false;
            show_weather = false;
          };
        };
      in
      {
        imports = [
          inputs.noctalia.homeModules.default
        ];

        config = lib.mkIf osConfig.features.noctalia.shell.enable {
          programs.noctalia = {
            enable = true;
            settings = {
              audio.enable_sounds = true;
              backdrop.enabled = lib.mkDefault true;
              bar.default = {
                center = [
                  "privacy"
                  "lock_keys"
                ];
                end = lib.mkMerge [
                  (lib.mkBefore [
                    "tray"
                    "notifications"
                    "network"
                    "volume"
                  ])
                  (lib.mkAfter [
                    "clock"
                    "date"
                  ])
                ];
                margin_ends = 0;
                padding = 12;
                radius = 0;
                shadow = false;
                start = [
                  "session"
                  "media"
                ];
                widget_spacing = 12;
              };
              battery.warning_threshold = 30;
              brightness = {
                enable_ddcutil = osConfig.features.ddcci.enable;
                minimum_brightness = 0.1;
                sync_all_monitors = true;
              };
              calendar.reminders.enabled = false;
              control_center = {
                calendar.show_events_card = true;
                shortcuts = [
                  { type = "clipboard"; }
                ];
              };
              desktop_widgets.enabled = false;
              hooks = {
                battery_discharging = "powerprofilesctl set power-saver";
                battery_plugged = "powerprofilesctl set balanced";
              };
              lockscreen = {
                fingerprint = false;
                transition = [ ];
              };
              lockscreen_widgets = lib.mkIf (displays != { }) {
                enabled = true;
                schema_version = 2;
                widget = lib.mkMerge (
                  lib.mapAttrsToList (name: display: {
                    "clock@${name}" = {
                      box_height = 128.0;
                      box_width = 296.0;
                      cx = display.width / 2.0;
                      cy = 276.0;
                      inherit (display) output;
                      placement_height = display.height;
                      placement_width = display.width;
                      settings = settings.lockscreen_widgets.clock;
                      type = "clock";
                    }
                    // display.clock;

                    "login_box@${name}" = {
                      box_height = 196.0;
                      box_width = 810.0;
                      cx = display.width / 2.0;
                      cy = display.height - 182.0;
                      inherit (display) output;
                      placement_height = display.height;
                      placement_width = display.width;
                      settings = settings.lockscreen_widgets.login_box;
                      type = "login_box";
                    }
                    // display.login_box;
                  }) displays
                );
                widget_order =
                  (map (name: "clock@${name}") (builtins.attrNames displays))
                  ++ (map (name: "login_box@${name}") (builtins.attrNames displays));
              };
              notification = {
                group_by_app = false;
                history_retention_hours = 1;
              };
              osd.kinds.media = false;
              plugins.source = [
                {
                  enabled = true;
                  kind = "path";
                  location = "${inputs.noctalia-official-plugins}";
                  name = "official";
                }
                {
                  enabled = true;
                  kind = "path";
                  location = "${inputs.noctalia-community-plugins}";
                  name = "community";
                }
              ];
              shell = {
                greeter_sync.auto_sync = true;
                launcher = {
                  categories = false;
                  compact = true;
                  layout = "simple";
                  providers.session.global = true;
                  show_app_origin_indicator = false;
                  track_usage = false;
                };
                polkit_agent = true;
                screenshot = {
                  annotate = true;
                  directory = "${config.xdg.userDirs.pictures}/Screenshots";
                };
                telemetry_enabled = false;
                window_switcher = {
                  current_workspace_only = true;
                  mru = true;
                  show_count = false;
                  style = "compact";
                };
              };
              theme = {
                mode = "dark";
                templates.enable_builtin_templates = true;
              };
              wallpaper.directory = "${config.xdg.userDirs.pictures}/Wallpapers";
              weather.enabled = false;
              widget = {
                clock.tooltip_format = "{:%H:%M:%S UTC%z}";
                date = {
                  format = "{:%d/%m/%y}";
                  tooltip_format = "{:%A %d, %B %Y}";
                };
                lock_keys = {
                  display = "full";
                  hide_when_off = true;
                };
                media = {
                  actions = {
                    scroll_left = "media previous";
                    scroll_right = "media next";
                  };
                  artist_first = true;
                  hide_album_art = true;
                  hide_when_no_media = true;
                  max_length = 800;
                  min_length = 0;
                  title_scroll = "on_hover";
                };
                network.show_label = false;
                privacy.hide_inactive = true;
                volume.actions = {
                  scroll_down = "volume-up";
                  scroll_left = "mic-volume-up";
                  scroll_right = "mic-volume-down";
                  scroll_up = "volume-down";
                };
              };
            };
            systemd.enable = true;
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
          inputs.noctalia.nixosModules.default
        ];

        config = lib.mkIf config.features.noctalia.shell.enable {
          features = {
            ddcci.enable = lib.mkDefault true;
            noctalia.shell = {
              ambient-sounds.enable = lib.mkDefault true;
              battery-power-management.enable = lib.mkDefault false;
              battery-threshold.enable = lib.mkDefault true;
              color-picker.enable = lib.mkDefault false;
              screen-recorder.enable = lib.mkDefault true;
            };
          };

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.dataHome}/noctalia"
                "${relativePath user.xdg.stateHome}/noctalia"
              ];
            }
          );

          programs.noctalia = {
            enable = true;
            recommendedServices.enable = true;
          };
        };

        options.features.noctalia.shell = {
          enable = lib.mkOption {
            default = false;
            description = "Enable Noctalia Shell (lightweight Wayland shell and bar).";
            type = lib.types.bool;
          };

          displays = lib.mkOption {
            default = { };
            description = "Per-display widget layouts generated for Noctalia Shell.";
            type = lib.types.attrsOf (
              lib.types.submodule (
                { name, ... }:
                {
                  options = {
                    output = lib.mkOption {
                      default = name;
                      description = "Noctalia output selector (connector name, make, model, description, or serial).";
                      type = lib.types.str;
                    };
                    width = lib.mkOption {
                      default = 1920.0;
                      description = "Logical width of the output for widget placement.";
                      type = lib.types.float;
                    };
                    height = lib.mkOption {
                      default = 1080.0;
                      description = "Logical height of the output for widget placement.";
                      type = lib.types.float;
                    };
                    clock = lib.mkOption {
                      default = { };
                      description = "Overrides for the lockscreen clock widget on this display.";
                      type = lib.types.attrs;
                    };
                    login_box = lib.mkOption {
                      default = { };
                      description = "Overrides for the lockscreen login_box widget on this display.";
                      type = lib.types.attrs;
                    };
                  };
                }
              )
            );
          };
        };
      };
  };
}
