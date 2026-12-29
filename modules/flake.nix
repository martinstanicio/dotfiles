{ inputs, ... }:
{
  flake-file = {
    formatter = pkgs: pkgs.nixfmt-rs;
    inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  imports = [
    inputs.flake-file.flakeModules.dendritic
  ];

  systems = [
    "aarch64-linux"
    "x86_64-linux"
  ];
}
