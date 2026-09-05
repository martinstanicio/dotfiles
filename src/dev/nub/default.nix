{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = [
    inputs.nub.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.nix-ld.enable = true;
}
