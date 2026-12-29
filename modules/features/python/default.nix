_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.python.enable {
        home.packages = [
          (pkgs.python3.withPackages osConfig.features.python.packages)
        ];
      };

    nixos.default =
      {
        lib,
        ...
      }:
      {
        options.features.python = {
          enable = lib.mkOption {
            default = false;
            description = "Enable Python 3 runtime.";
            type = lib.types.bool;
          };

          packages = lib.mkOption {
            default = _: [ ];
            defaultText = lib.literalExpression "_: [ ]";
            description = "Python packages to include in the Python 3 environment.";
            type = lib.types.functionTo (lib.types.listOf lib.types.package);
          };
        };
      };
  };
}
