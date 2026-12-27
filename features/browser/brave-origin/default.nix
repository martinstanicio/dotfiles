_: {
  features.browser.available = [ "brave-origin" ];

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.browser.brave-origin.enable {
        home.packages = with pkgs; [
          brave-origin
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "brave-origin" ];
      };

    nixos.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        config = lib.mkMerge [
          (lib.mkIf (config.features.browser.default == "brave-origin") {
            features.browser = {
              brave-origin.enable = lib.mkDefault true;
              resolved = {
                chromiumProfileDir = "BraveSoftware/Brave-Origin";
                command = "brave-origin";
                desktopFile = "brave-origin.desktop";
                package = pkgs.brave-origin;
              };
            };
          })

          (lib.mkIf config.features.browser.brave-origin.enable {
            features = {
              gnome-keyring.enable = lib.mkDefault true;
              python = lib.mkIf config.features.noctalia.shell.enable {
                enable = lib.mkDefault true;
                packages =
                  ps: with ps; [
                    pillow
                  ];
              };
            };

            preservation.preserveAt."/persist".users = config.features.preservation.perUser (
              { relativePath, user, ... }:
              {
                directories = [
                  "${relativePath user.xdg.configHome}/BraveSoftware"
                ];
              }
            );
          })
        ];

        options.features.browser.brave-origin.enable = lib.mkOption {
          default = false;
          description = "Enable Brave Origin web browser.";
          type = lib.types.bool;
        };
      };
  };
}
