{
  config,
  inputs,
  lib,
  ...
}:
let
  mkHost =
    hostname: hostModule:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        {
          home-manager.sharedModules = [ config.flake.modules.homeManager.default ];
          networking.hostName = hostname;
          nix = {
            nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
            registry.nixpkgs.flake = inputs.nixpkgs;
            settings = {
              extra-substituters = [ "https://nix-community.cachix.org" ];
              extra-trusted-public-keys = [
                "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
              ];
            };
          };
        }
        inputs.home-manager.nixosModules.home-manager
        config.flake.modules.nixos.default
        hostModule
      ];
    };
in
{
  flake-file.inputs.home-manager = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:nix-community/home-manager";
  };

  flake.nixosConfigurations = lib.mapAttrs mkHost (
    builtins.removeAttrs config.flake.modules.nixos [ "default" ]
  );
}
