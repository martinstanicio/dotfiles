{
  config,
  lib,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  config = lib.mkIf config.features.zoxide.enable {
    home-manager.sharedModules = [
      {
        programs.zoxide = {
          enable = true;
          enableBashIntegration = config.features.bash.enable;
          enableFishIntegration = config.features.fish.enable;
        };
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".local/share/zoxide"
      ];
    });
  };

  options.features.zoxide.enable = lib.mkOption {
    default = false;
    description = "Enable zoxide (a smarter cd command).";
    type = lib.types.bool;
  };
}
