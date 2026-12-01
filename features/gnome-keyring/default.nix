{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    let
      normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
    in
    {
      config = lib.mkIf config.features.gnome-keyring.enable {
        preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
          directories = [
            ".local/share/keyrings"
          ];
        });

        services.gnome.gnome-keyring.enable = true;
      };

      options.features.gnome-keyring.enable = lib.mkOption {
        default = false;
        description = "Enable GNOME Keyring (Secret Service provider).";
        type = lib.types.bool;
      };
    };
}
