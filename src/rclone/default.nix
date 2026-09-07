{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    rclone
  ];

  programs.fuse.userAllowOther = true;
}
