_: {
  flake.modules.nixos.fiordland =
    {
      config,
      lib,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot = {
        initrd.availableKernelModules = [
          "ahci"
          "ehci_pci"
          "firewire_ohci"
          "sd_mod"
          "sdhci_pci"
          "sr_mod"
          "usb_storage"
        ];
        kernelModules = [ "kvm-intel" ];
      };

      features = {
        disko = {
          bootMode = "bios";
          device = "/dev/disk/by-id/ata-WDC_WD5000LPCX-00VHAT0_WD-WXD1AA6DKCJR";
          enable = true;
          swapSize = "5G";
        };
        preservation.enable = true;
      };

      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      services.logind.settings.Login.HandleLidSwitchExternalPower = "lock";

      zramSwap.enable = true;
    };
}
