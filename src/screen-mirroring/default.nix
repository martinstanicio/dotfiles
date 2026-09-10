{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    jq
    wl-mirror
  ];
}
