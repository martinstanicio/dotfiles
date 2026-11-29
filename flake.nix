{
  inputs = {
    antigravity-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:jacopone/antigravity-nix";
    };
    disko = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/disko";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager";
    };
    import-tree.url = "github:denful/import-tree";
    luciole = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/luciole";
    };
    nix-index-database = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nix-index-database";
    };
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    noctalia = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/noctalia";
    };
    noctalia-community-plugins = {
      flake = false;
      url = "github:noctalia-dev/community-plugins";
    };
    noctalia-greeter = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/noctalia-greeter";
    };
    noctalia-official-plugins = {
      flake = false;
      url = "github:noctalia-dev/official-plugins";
    };
    preservation.url = "github:nix-community/preservation";
    umbriel = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:noctalia-dev/umbriel";
    };
  };

  outputs = {
    home-manager,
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
          home-manager.nixosModules.home-manager
          (import-tree ./features)
          ./hosts/common.nix
          ./hosts/${hostname}
        ];
      };
  in {
    nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;
  };
}
