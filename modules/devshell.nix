{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    {
      options.devShellPackages = lib.mkOption {
        type = lib.types.listOf lib.types.package;
        default = [ ];
        description = "Packages to include in the default devShell.";
      };

      config = {
        devShellPackages = with pkgs; [
          just
          nixos-anywhere
        ];

        devShells.default = pkgs.mkShell {
          packages = config.devShellPackages;
        };
      };
    };
}
