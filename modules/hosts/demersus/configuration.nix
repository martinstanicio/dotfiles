_: {
  flake.modules.nixos.demersus =
    { config, ... }:
    {
      environment.etc."ssh/ssh_host_ed25519_key.pub".source = ./ssh_host_ed25519_key.pub;

      features = {
        antigravity.app.enable = true;
        browser = {
          default = "brave-origin";
          zen-browser.enable = true;
        };
        clipboard.enable = true;
        cursor.enable = true;
        development.enable = true;
        fonts.enable = true;
        gaming.enable = true;
        keepassxc.enable = true;
        localsend.enable = true;
        mirror.enable = true;
        network.enable = true;
        noctalia = {
          enable = true;
          shell.displays."0x1521" = {
            height = 1080.0;
            width = 1920.0;
          };
        };
        onlyoffice.enable = true;
        piper.enable = true;
        plymouth.enable = true;
        podman.enable = true;
        quickemu.enable = true;
        rustdesk.enable = true;
        spotifast.enable = true;
        sshd.enable = true;
        tailscale.enable = true;
        terminal.default = "kitty";
        vesktop.enable = true;
        vscode.enable = true;
        zapfast.enable = true;
      };

      sops.secrets.ssh-host-ed25519-key = {
        key = "ssh-private-key";
        mode = "0600";
        path = config.features.sshd.hostKey;
        sopsFile = ./secrets.yaml;
      };
    };
}
