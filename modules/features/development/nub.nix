{ inputs, ... }: {
  flake-file.inputs.nub = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:nubjs/nub";
  };

  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.development.nub.enable {
        home.packages = [
          inputs.nub.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        programs.television = {
          builtinChannels = [
            "node-packages"
            "npm-packages"
            "npm-scripts"
          ];
          extraPackages = with pkgs; [
            jq
          ];
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.development.nub.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.binHome}"
                "${relativePath user.xdg.cacheHome}/nub"
                "${relativePath user.xdg.configHome}/nub"
                "${relativePath user.xdg.dataHome}/nub"
              ];
            }
          );

          programs.nix-ld.enable = true;
        };

        options.features.development.nub.enable = lib.mkOption {
          default = false;
          description = "Enable nub (Node.js/JavaScript runtime manager).";
          type = lib.types.bool;
        };
      };
  };
}
