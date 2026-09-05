{pkgs, ...}: {
  imports = [../.];

  boot.supportedFilesystems = ["vfat"];

  environment.systemPackages = with pkgs; [
    dosfstools
  ];
}
