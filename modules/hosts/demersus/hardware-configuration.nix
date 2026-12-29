_: {
  flake.modules.nixos.demersus =
    {
      config,
      lib,
      modulesPath,
      pkgs,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot = {
        initrd = {
          availableKernelModules = [
            "ahci"
            "nvme"
            "sd_mod"
            "xhci_pci"
          ];
          kernelModules = [ "i915" ];
        };
        kernelModules = [ "kvm-intel" ];
      };

      features = {
        disko = {
          device = "/dev/disk/by-id/nvme-SAMSUNG_MZVL4512HBLU-00BTW_S73DNU1W221886";
          enable = true;
          swapSize = "16G";
        };
        preservation.enable = true;
      };

      hardware = {
        cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
        graphics = {
          enable = true;
          extraPackages = with pkgs; [
            intel-media-driver
            vpl-gpu-rt
          ];
        };
        nvidia = {
          modesetting.enable = true;
          nvidiaSettings = false;
          open = true;
          powerManagement = {
            enable = true;
            finegrained = true;
          };
          prime = {
            intelBusId = "PCI:0:2:0";
            nvidiaBusId = "PCI:1:0:0";
            offload = {
              enable = true;
              enableOffloadCmd = true;
            };
          };
        };
      };

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      services = {
        thermald.enable = true;
        xserver.videoDrivers = [ "nvidia" ];
      };

      zramSwap.enable = true;
    };
}
