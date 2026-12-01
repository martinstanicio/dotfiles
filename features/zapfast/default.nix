{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.zapfast.enable {
        home.packages = with pkgs; [
          zapfast
        ];

        programs.noctalia.settings.theme.templates.community_ids = [ "zapfast" ];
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
        config = lib.mkIf config.features.zapfast.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".cache/zapfast"
              ".config/zapfast"
              ".local/state/zapfast"
            ];
          });
        };

        options.features.zapfast.enable = lib.mkOption {
          default = false;
          description = "Enable ZapFast (fast native WhatsApp client).";
          type = lib.types.bool;
        };
      };
  };
}
