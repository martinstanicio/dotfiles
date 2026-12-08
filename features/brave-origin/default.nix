_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.brave-origin.enable {
        home.packages =
          with pkgs;
          [
            brave-origin
          ]
          ++ lib.optional osConfig.features.noctalia.shell.enable (python3.withPackages (ps: [ ps.pillow ]));

        programs.noctalia.settings.theme.templates.community_ids = [ "brave-origin" ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.brave-origin.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/BraveSoftware"
            ];
          });
        };

        options.features.brave-origin.enable = lib.mkOption {
          default = false;
          description = "Enable Brave Origin web browser.";
          type = lib.types.bool;
        };
      };
  };
}
