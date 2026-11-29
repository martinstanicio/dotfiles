{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: let
  normalUsers = builtins.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );
in {
  config = lib.mkIf config.features.antigravity-cli.enable {
    home-manager.sharedModules = [
      {
        home.packages = [
          inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli
        ];
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".gemini"
      ];
    });
  };

  options.features.antigravity-cli.enable = lib.mkOption {
    default = false;
    description = "Enable Google Antigravity CLI (agy).";
    type = lib.types.bool;
  };
}
