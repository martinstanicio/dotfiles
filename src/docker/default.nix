{...}: {
  boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 0;

  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };
}
