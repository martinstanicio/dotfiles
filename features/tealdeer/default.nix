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
  config = lib.mkIf config.features.tealdeer.enable {
    home-manager.sharedModules = [
      {
        home.packages = [pkgs.tealdeer];
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".cache/tealdeer"
      ];
    });
  };

  options.features.tealdeer.enable = lib.mkOption {
    default = false;
    description = "Enable tealdeer (fast tldr client written in Rust).";
    type = lib.types.bool;
  };
}
