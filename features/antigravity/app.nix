{ inputs, ... }: {
  flake-file.inputs.antigravity-nix = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:jacopone/antigravity-nix";
  };

  flake.modules = {
    homeManager.default =
      {
        config,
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
              browserProfileDir = "${config.xdg.configHome}/BraveSoftware/Brave-Origin";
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
      {
        config = lib.mkIf config.features.antigravity.app.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.configHome}/antigravity"
                "${relativePath user.xdg.configHome}/Antigravity"
                ".gemini"
              ];
            }
          );
        };

        options.features.antigravity.app.enable = lib.mkOption {
          default = false;
          description = "Enable Google Antigravity App (2.0).";
          type = lib.types.bool;
        };
      };
  };
}
