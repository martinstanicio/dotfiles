{pkgs, ...}: {
  imports = [../.];

  fonts = {
    packages = with pkgs; [
      fira-sans
      fira-code
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = ["Fira Code"];
        sansSerif = ["Fira Sans"];
      };
    };
  };
}
