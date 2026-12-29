_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.mirror.enable {
        home.packages = with pkgs; [
          wl-mirror
        ];
      };

    nixos.default = { lib, ... }: {
      options.features.mirror.enable = lib.mkOption {
        default = false;
        description = "Enable screen mirroring with wl-mirror.";
        type = lib.types.bool;
      };
    };
  };
}
