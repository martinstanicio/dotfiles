{...}: {
  home = {
    username = "martin";
    homeDirectory = "/home/martin";
  };

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      user = {
        name = "Martín Stanicio";
        email = "martuytimo@gmail.com";
      };
      gpg.format = "ssh";
      push.autoSetupRemote = true;
    };
    signing = {
      key = "/home/martin/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
  };

  programs.ssh = {
    enable = true;
    extraConfig = "AddKeysToAgent yes";
  };

  home.stateVersion = "26.05";
}
