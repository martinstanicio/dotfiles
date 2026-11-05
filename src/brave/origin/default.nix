{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = [
    inputs.brave-browser-nix.packages.${pkgs.stdenv.hostPlatform.system}.brave-origin
  ];
}
