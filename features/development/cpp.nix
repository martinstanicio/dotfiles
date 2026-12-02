{ ... }: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.development.cpp.enable {
        home.packages = with pkgs; [
          gcc
          gnumake
        ];
      };

    nixos.default = { lib, ... }: {
      options.features.development.cpp.enable = lib.mkOption {
        default = false;
        description = "Enable C/C++ development tools.";
        type = lib.types.bool;
      };
    };
  };
}
