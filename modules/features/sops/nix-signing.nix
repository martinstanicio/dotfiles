_: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      ...
    }:
    {
      config = lib.mkMerge [
        {
          nix.settings.extra-trusted-public-keys = [
            "dotfiles-1:abhe7Q8GnaSf4y5jjrPFUJEh6Q2FodDEBfJr65zXGB4="
          ];
        }

        (lib.mkIf (config.features.sops.enable && config.features.sops.nix-signing.enable) {
          nix.settings.secret-key-files = [ config.sops.secrets.nix-signing-key.path ];

          sops.secrets.nix-signing-key = {
            mode = "0400";
          };
        })
      ];

      options.features.sops.nix-signing.enable = lib.mkOption {
        default = false;
        description = "Sign Nix store paths built on this host using the shared sops-managed signing key.";
        type = lib.types.bool;
      };
    };
}
