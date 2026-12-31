_: {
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

        programs.zed-editor.extensions = [
          "ruff"
          "ty"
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
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.binHome}"
                "${relativePath user.xdg.cacheHome}/uv"
                "${relativePath user.xdg.configHome}/uv"
                "${relativePath user.xdg.dataHome}/uv"
              ];
            }
          );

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
