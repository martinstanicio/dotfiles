{ inputs, ... }: {
  flake-file.inputs.antigravity-nix = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:jacopone/antigravity-nix";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      let
        basePkg = inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity;

        package =
          if osConfig.features.brave-origin.enable then
            basePkg.override {
              browserPkg = pkgs.brave-origin;
              browserProfileDir = "$HOME/.config/BraveSoftware/Brave-Origin";
            }
          else
            basePkg;
      in
      lib.mkIf osConfig.features.antigravity.app.enable {
        home.packages = [ package ] ++ lib.optional osConfig.features.noctalia.shell.enable pkgs.jq;
        programs.noctalia.settings.theme.templates.community_ids = [ "antigravity" ];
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
        config = lib.mkIf config.features.antigravity.app.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".config/antigravity"
              ".config/Antigravity"
              ".gemini"
            ];
          });
        };

        options.features.antigravity.app.enable = lib.mkOption {
          default = false;
          description = "Enable Google Antigravity App (2.0).";
          type = lib.types.bool;
        };
      };
  };
}
