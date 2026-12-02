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
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.development.nub.enable {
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
