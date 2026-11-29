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

  basePkg = inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity;

  package =
    if config.features.brave-origin.enable
    then
      basePkg.override {
        browserPkg = pkgs.brave-origin;
        browserProfileDir = "$HOME/.config/BraveSoftware/Brave-Origin";
      }
    else basePkg;
in {
  config = lib.mkIf config.features.antigravity.enable {
    home-manager.sharedModules = [
      {
        home.packages = [package];
        programs.noctalia.settings.theme.templates.community_ids = ["antigravity"];
      }
    ];

    preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
      directories = [
        ".config/antigravity"
        ".config/Antigravity"
        ".gemini"
      ];
    });
  };

  options.features.antigravity.enable = lib.mkOption {
    default = false;
    description = "Enable Google Antigravity 2.0.";
    type = lib.types.bool;
  };
}
