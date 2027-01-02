_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.fd.enable {
        programs.fd.enable = true;
      };

    nixos.default =
      { lib, ... }:
      {
        options.features.fd.enable = lib.mkOption {
          default = true;
          description = "Enable fd (a simple, fast and user-friendly alternative to find).";
          type = lib.types.bool;
        };
      };
  };
}
