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
      let
        normalUsers = builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser) config.users.users);
      in
      {
        config = lib.mkIf config.features.development.nub.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".cache/nub"
              ".config/nub"
              ".local/bin"
              ".local/share/nub"
            ];
          });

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
