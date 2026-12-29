_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkMerge [
        (lib.mkIf config.features.noctalia.enable {
          features.noctalia = {
            greeter.enable = lib.mkDefault true;
            luciole.enable = lib.mkDefault true;
            shell.enable = lib.mkDefault true;
            umbriel.enable = lib.mkDefault true;
          };
        })

        (lib.mkIf
          (
            config.features.noctalia.greeter.enable
            || config.features.noctalia.luciole.enable
            || config.features.noctalia.shell.enable
            || config.features.noctalia.umbriel.enable
          )
          {
            nix.settings = {
              extra-substituters = [ "https://noctalia.cachix.org" ];
              extra-trusted-public-keys = [
                "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
              ];
            };
          }
        )
      ];

      options.features.noctalia.enable = lib.mkOption {
        default = false;
        description = "Enable the full Noctalia suite (shell, greeter, umbriel, and luciole).";
        type = lib.types.bool;
      };
    };
}
