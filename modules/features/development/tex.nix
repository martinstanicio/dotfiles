_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.development.tex.enable {
        home.packages = with pkgs; [
          badness
          texliveFull
        ];

        programs.zed-editor.extensions = [ "latex" ];
      };

    nixos.default = { lib, ... }: {
      options.features.development.tex.enable = lib.mkOption {
        default = false;
        description = "Enable TeX/LaTeX development tools.";
        type = lib.types.bool;
      };
    };
  };
}
