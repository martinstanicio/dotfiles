{
  config,
  lib,
  pkgs,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  config = lib.mkIf config.features.brave-origin.enable {
    features.gnome-keyring.enable = lib.mkDefault true;

    home-manager.sharedModules = [
      {
        home.packages = with pkgs; [
          brave-origin
        ];
      }
    ];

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
}
