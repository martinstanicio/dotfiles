{pkgs, ...}: {
  imports = [../.];

  boot.supportedFilesystems = ["exfat"];

  environment.systemPackages = with pkgs; [
    exfatprogs
  ];
}
