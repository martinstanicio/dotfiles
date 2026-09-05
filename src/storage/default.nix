{pkgs, ...}: {
  imports = [../gtk];

  environment.systemPackages = with pkgs; [
    gnome-disk-utility
    smartmontools
  ];
}
