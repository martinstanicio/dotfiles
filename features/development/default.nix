{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.development.enable {
        features.development.tex.enable = lib.mkDefault true;
      };

      options.features.development.enable = lib.mkOption {
        default = false;
        description = "Enable all development tools.";
        type = lib.types.bool;
      };
    };
}
