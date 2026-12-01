{ ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkIf config.features.noctalia.enable {
        features = {
          luciole.enable = lib.mkDefault true;
          noctalia-greeter.enable = lib.mkDefault true;
          noctalia-shell.enable = lib.mkDefault true;
          umbriel.enable = lib.mkDefault true;
        };
      };

      options.features.noctalia.enable = lib.mkOption {
        default = false;
        description = "Enable the full Noctalia suite (shell, greeter, umbriel, and luciole).";
        type = lib.types.bool;
      };
    };
}
