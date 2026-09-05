{pkgs, ...}: {
  imports = [../../gtk];

  environment.systemPackages = with pkgs; [
    nautilus
  ];

  services.gvfs.enable = true;
}
