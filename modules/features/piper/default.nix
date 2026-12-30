_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      config = lib.mkIf config.features.piper.enable {
        environment.systemPackages = with pkgs; [
          piper
        ];

        features.gtk.enable = lib.mkDefault true;

        services.ratbagd.enable = true;
      };

      options.features.piper.enable = lib.mkOption {
        default = false;
        description = "Enable Piper (GTK application to configure gaming mice via ratbagd).";
        type = lib.types.bool;
      };
    };
}
