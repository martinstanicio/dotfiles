_: {
  flake.modules = {
    homeManager.default =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      lib.mkIf osConfig.features.development.nix.enable {
        home.packages = with pkgs; [
          nixd
          nixfmt-rs
          statix
        ];
      };

    nixos.default = { lib, ... }: {
      options.features.development.nix.enable = lib.mkOption {
        default = false;
        description = "Enable Nix development tools.";
        type = lib.types.bool;
      };
    };
  };

  perSystem =
    { pkgs, ... }:
    {
      devShellPackages = with pkgs; [
        nixd
        nixfmt-rs
        statix
      ];
    };
}
