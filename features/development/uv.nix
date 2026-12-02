{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.development.uv.enable {
        home.packages = with pkgs; [
          uv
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
        config = lib.mkIf config.features.development.uv.enable {
          preservation.preserveAt."/persist".users = lib.genAttrs normalUsers (_: {
            directories = [
              ".cache/uv"
              ".config/uv"
              ".local/bin"
              ".local/share/uv"
            ];
          });

          programs.nix-ld.enable = true;
        };

        options.features.development.uv.enable = lib.mkOption {
          default = false;
          description = "Enable uv (Python package and project manager).";
          type = lib.types.bool;
        };
      };
  };
}
