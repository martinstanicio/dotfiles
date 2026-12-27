{ inputs, ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.antigravity.cli.enable {
        home.packages = [
          inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli
        ];
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.antigravity.cli.enable {
          features.gnome-keyring.enable = lib.mkDefault true;

          preservation.preserveAt."/persist".users = config.features.preservation.perUser (_: {
            directories = [
              ".gemini"
            ];
          });
        };

        options.features.antigravity.cli.enable = lib.mkOption {
          default = false;
          description = "Enable Google Antigravity CLI (agy).";
          type = lib.types.bool;
        };
      };
  };
}
