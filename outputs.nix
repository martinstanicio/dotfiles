inputs:
inputs.flake-parts.lib.mkFlake { inherit inputs; } (
  { config, ... }:
  let
    selfConfig = config;
    inherit (inputs)
      flake-file
      flake-parts
      home-manager
      import-tree
      nixpkgs
      ;

    users = builtins.attrNames (
      nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./users)
    );

    hosts = builtins.attrNames (
      nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts)
    );

    mkHost =
      hostname:
      nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          {
            home-manager.sharedModules = [ config.flake.modules.homeManager.default ];
            networking.hostName = hostname;
            nix = {
              nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
              registry.nixpkgs.flake = inputs.nixpkgs;
            };
          }
          home-manager.nixosModules.home-manager
          config.flake.modules.nixos.default
          ./common.nix
          ./hosts/${hostname}
        ]
        ++ map (username: ./users/${username}) users;
      };
  in
  {
    flake.nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;

    flake-file = {
      formatter = pkgs: pkgs.nixfmt-rs;
      inputs = {
        flake-file.url = "github:denful/flake-file";
        flake-parts = {
          inputs.nixpkgs-lib.follows = "nixpkgs";
          url = "github:hercules-ci/flake-parts";
        };
        home-manager = {
          inputs.nixpkgs.follows = "nixpkgs";
          url = "github:nix-community/home-manager";
        };
        import-tree.url = "github:denful/import-tree";
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        nuschtos-search.url = "github:NuschtOS/search";
      };
    };

    imports = [
      flake-file.flakeModules.default
      flake-parts.flakeModules.modules
      (import-tree ./features)
    ];

    perSystem =
      {
        config,
        pkgs,
        system,
        ...
      }:
      let
        installScript = pkgs.writeShellApplication {
          name = "install";
          runtimeInputs = with pkgs; [
            coreutils
            nix
            nixos-anywhere
          ];
          text = builtins.readFile ./install.sh;
        };
      in
      {
        options.devShellPackages = nixpkgs.lib.mkOption {
          type = nixpkgs.lib.types.listOf nixpkgs.lib.types.package;
          default = [ ];
          description = "Packages to include in the default devShell.";
        };

        config = {
          apps.install = {
            type = "app";
            program = "${installScript}/bin/install";
          };

          devShellPackages = with pkgs; [
            just
            nixos-anywhere
          ];

          devShells.default = pkgs.mkShell {
            packages = config.devShellPackages;
          };

          packages = {
            docs =
              let
                eval = nixpkgs.lib.evalModules {
                  modules = [
                    selfConfig.flake.modules.nixos.default
                    ./common.nix
                    {
                      config._module.check = false;
                      options._module.args = nixpkgs.lib.mkOption { internal = true; };
                    }
                  ]
                  ++ map (username: ./users/${username}) users;
                  specialArgs = {
                    inherit inputs pkgs;
                    modulesPath = "${nixpkgs}/nixos/modules";
                  };
                };
                optionsJSON =
                  (pkgs.nixosOptionsDoc {
                    inherit (eval) options;
                    transformOptions =
                      opt:
                      if
                        opt.loc != [ ]
                        && builtins.elem (builtins.head opt.loc) [
                          "features"
                          "users"
                        ]
                        && builtins.any (d: nixpkgs.lib.hasPrefix (toString ./.) (toString d)) opt.declarations
                      then
                        opt
                        // {
                          declarations = map (
                            d: nixpkgs.lib.removeSuffix ", via option flake.modules.nixos.default" (toString d)
                          ) opt.declarations;
                        }
                      else
                        opt // { visible = false; };
                    warningsAreErrors = false;
                  }).optionsJSON
                  + "/share/doc/nixos/options.json";
              in
              inputs.nuschtos-search.packages.${system}.mkSearch {
                inherit optionsJSON;
                hashLocation = true;
                title = "Dotfiles";
                urlPrefix = "https://github.com/martinstanicio/dotfiles/blob/main/";
              };

            iso =
              (nixpkgs.lib.nixosSystem {
                inherit system;
                modules = [
                  "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
                  (
                    { lib, ... }:
                    {
                      console.useXkbConfig = true;

                      image.fileName = lib.mkForce "nixos-installer-${system}.iso";

                      networking = {
                        hostName = "nixos-installer";
                        networkmanager.enable = true;
                        wireless.enable = lib.mkForce false;
                      };

                      nix.settings.experimental-features = [
                        "flakes"
                        "nix-command"
                      ];

                      services = {
                        avahi = {
                          enable = true;
                          nssmdns4 = true;
                          openFirewall = true;
                          settings.publish = {
                            disable-publishing = false;
                            publish-addresses = true;
                          };
                        };
                        openssh = {
                          enable = true;
                          settings.PermitRootLogin = "prohibit-password";
                        };
                        xserver.xkb = {
                          layout = "us";
                          variant = "altgr-intl";
                        };
                      };

                      users.users.root.openssh.authorizedKeys.keyFiles = builtins.filter builtins.pathExists (
                        map (username: ./users/${username}/id_ed25519.pub) users
                      );
                    }
                  )
                ];
              }).config.system.build.isoImage;
          };
        };
      };

    systems = [
      "aarch64-linux"
      "x86_64-linux"
    ];
  }
)
