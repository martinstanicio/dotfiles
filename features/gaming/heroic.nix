_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.gaming.heroic.enable {
        home.packages = with pkgs; [
          heroic
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "heroiclauncher" ];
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
        config = lib.mkIf config.features.gaming.heroic.enable {
          hardware.graphics.enable32Bit = true;

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/heroic"
              ".config/legendary"
              "Games/Heroic"
            ];
          });
        };

        options.features.gaming.heroic.enable = lib.mkOption {
          default = false;
          description = "Enable Heroic Games Launcher (GOG, Epic, and Amazon Games launcher).";
          type = lib.types.bool;
        };
      };
  };
}
