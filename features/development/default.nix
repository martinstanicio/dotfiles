{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.development.enable {
        features.development = {
          cpp.enable = lib.mkDefault true;
          nix.enable = lib.mkDefault true;
          nub.enable = lib.mkDefault true;
          tex.enable = lib.mkDefault true;
          uv.enable = lib.mkDefault true;
        };
      };

      options.features.development.enable = lib.mkOption {
        default = false;
        description = "Enable all development tools.";
        type = lib.types.bool;
      };
    };
}
