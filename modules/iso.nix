{
  config,
  inputs,
  lib,
  ...
}:
let
  selfConfig = config;
  inherit (inputs) nixpkgs;
in
{
  config.perSystem =
    { system, ... }:
    {
      packages.iso =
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

                users.users.root.openssh.authorizedKeys.keyFiles = selfConfig.iso.authorizedKeyFiles;
              }
            )
          ];
        }).config.system.build.isoImage;
    };

  options.iso.authorizedKeyFiles = lib.mkOption {
    type = lib.types.listOf lib.types.path;
    default = [ ];
    description = "SSH public key files authorized for root on the installer ISO.";
  };
}
