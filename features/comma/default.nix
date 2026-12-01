{inputs, ...}: {
  flake.modules = {
    homeManager.default = {
      lib,
      osConfig,
      ...
    }: {
      imports = [
        inputs.nix-index-database.homeModules.default
      ];

      config = lib.mkIf osConfig.features.comma.enable {
        programs.nix-index-database.comma.enable = true;
      };
    };

    nixos.default = {lib, ...}: {
      options.features.comma.enable = lib.mkOption {
        default = false;
        description = "Enable comma (run software without installing it, powered by nix-index-database).";
        type = lib.types.bool;
      };
    };
  };
}
