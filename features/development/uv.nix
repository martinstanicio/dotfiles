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
      {
        config = lib.mkIf config.features.development.uv.enable {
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
