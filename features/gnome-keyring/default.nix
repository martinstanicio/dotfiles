_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.gnome-keyring.enable {
        preservation.preserveAt."/persist".users = config.features.preservation.perUser (
          { relativePath, user, ... }:
          {
            directories = [
              "${relativePath user.xdg.dataHome}/keyrings"
            ];
          }
        );

        services.gnome.gnome-keyring.enable = true;
      };

      options.features.gnome-keyring.enable = lib.mkOption {
        default = false;
        description = "Enable GNOME Keyring (Secret Service provider).";
        type = lib.types.bool;
      };
    };
}
