{ lib, ... }:
{
  features = {
    development = {
      nix.enable = true;
      nub.enable = true;
    };
    wsl.enable = true;
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
