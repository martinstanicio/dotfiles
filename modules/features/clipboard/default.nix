_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.clipboard.enable {
        home.packages = with pkgs; [
          wl-clipboard
        ];
      };

    nixos.default = { lib, ... }: {
      options.features.clipboard.enable = lib.mkOption {
        default = false;
        description = "Enable Wayland clipboard utilities (wl-clipboard).";
        type = lib.types.bool;
      };
    };
  };
}
