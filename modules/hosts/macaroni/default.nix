_: {
  flake.modules.nixos.macaroni =
    { lib, ... }:
    {
      features = {
        development = {
          nix.enable = true;
          nub.enable = true;
        };
        sops.enable = false;
        wsl.enable = true;
      };

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    };
}
