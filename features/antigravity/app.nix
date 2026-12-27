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
        browser = osConfig.features.browser.resolved;

        package =
          if browser.package != null && browser.chromiumProfileDir != null then
            basePkg.override {
              browserPkg = browser.package;
              browserProfileDir = "${config.xdg.configHome}/${browser.chromiumProfileDir}";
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
          features.gnome-keyring.enable = lib.mkDefault true;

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
