{
  inputs = {
    import-tree.url = "github:denful/import-tree";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {
    import-tree,
    nixpkgs,
    ...
  } @ inputs: let
    hosts = builtins.attrNames (
      nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts)
    );

    mkHost = hostname:
      nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          {networking.hostName = hostname;}
          (import-tree ./users)
          ./hosts/common.nix
          ./hosts/${hostname}
        ];
      };
  in {
    nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;
  };
}
