{ inputs, ... }: {
  flake-file.inputs.luciole = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:noctalia-dev/luciole";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      {
        imports = [
          inputs.luciole.homeModules.default
        ];

        config = lib.mkIf osConfig.features.noctalia.luciole.enable {
          programs = {
            luciole = {
              enable = true;
              settings.browser = {
                always_show_tab_bar = false;
                drop_action = "move";
                keybinds = {
                  edit_location = [
                    "Ctrl+L"
                    "Alt+D"
                  ];
                  move_down = [
                    "Down"
                    "Alt+J"
                  ];
                  move_left = [
                    "Left"
                    "Alt+H"
                  ];
                  move_right = [
                    "Right"
                    "Alt+L"
                  ];
                  move_up = [
                    "Up"
                    "Alt+K"
                  ];
                  toggle_preview = [
                    "F8"
                    "Ctrl+Alt+B"
                  ];
                  toggle_sidebar = [
                    "F9"
                    "Ctrl+B"
                  ];
                };
                operations_button = "busy";
                remember_recent = false;
                selection_gutters = false;
                show_close_buttons = false;
                show_new_folder_button = false;
                show_parent_button = false;
                show_preview = true;
                show_recent = false;
                show_sidebar_button = false;
                show_type_column = false;
                show_view_switch = false;
                single_click_location_edit = true;
                typing_mode = "typeahead";
              };
            };
            noctalia.settings.theme.templates.builtin_ids = [ "luciole" ];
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
          inputs.luciole.nixosModules.default
        ];

        config = lib.mkIf config.features.noctalia.luciole.enable {
          features.gnome-keyring.enable = lib.mkDefault true;
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/gtk-3.0"
              ];
            }
          );
          programs.luciole.enable = true;
          security.polkit.enable = lib.mkDefault true;
          services = {
            avahi = {
              enable = lib.mkDefault true;
              nssmdns4 = lib.mkDefault true;
            };
            gvfs.enable = lib.mkDefault true;
            udisks2.enable = lib.mkDefault true;
          };
          xdg.portal = {
            config = lib.mkIf (!config.features.noctalia.umbriel.enable) {
              common."org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
            };
            enable = lib.mkDefault true;
            extraPortals = lib.optional (
              config.programs.luciole.package != null
            ) config.programs.luciole.package;
          };
        };

        options.features.noctalia.luciole.enable = lib.mkOption {
          default = false;
          description = "Enable Luciole (native Wayland file manager).";
          type = lib.types.bool;
        };
      };
  };
}
