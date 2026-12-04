_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.gaming.enable {
        features.gaming = {
          freesmlauncher.enable = lib.mkDefault true;
          heroic.enable = lib.mkDefault true;
          steam.enable = lib.mkDefault true;
        };
      };

      options.features.gaming.enable = lib.mkOption {
        default = false;
        description = "Enable all gaming tools and launchers.";
        type = lib.types.bool;
      };
    };
}
