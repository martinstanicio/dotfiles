{
  config,
  lib,
  pkgs,
  ...
}:
let
  email = "57376220+martinstanicio@users.noreply.github.com";
  githubUsername = "martinstanicio";
  initials = "ms";
  name = "Martin Stanicio";
  username = "martin";
  useClanPassword = !config.features.wsl.enable;
in
{
  config = lib.mkIf config.features.users.${username}.enable {
    clan.core.vars.generators."password-${username}" = lib.mkIf useClanPassword {
      files.hash.secret = true;

      prompts.password = {
        description = "Password for user ${username}";
        type = "hidden";
      };

      runtimeInputs = [ pkgs.mkpasswd ];

      script = ''
        mkpasswd -m yescrypt < "$prompts/password" > "$out/hash"
      '';
    };

    home-manager.users.${username} = {
      home = {
        file = {
          ".ssh/allowed_signers".text = ''
            ${email} namespaces="git" ${lib.trim (builtins.readFile ./id_ed25519.pub)}
          '';
          ".ssh/id_ed25519.pub" = lib.mkIf config.features.sops.enable {
            source = ./id_ed25519.pub;
          };
        };
        inherit username;
      };

      programs = {
        git.settings = {
          url.${
            if config.features.ssh.enable then
              "git@github.com:${githubUsername}/"
            else
              "https://github.com/${githubUsername}/"
          }.insteadOf =
            "${initials}:";
          user = { inherit email name; };
        };

        vim.defaultEditor = true;
      };
    };

    users.users.${username} = {
      description = name;
      extraGroups = [ "wheel" ];
      hashedPasswordFile = lib.mkIf useClanPassword config.clan.core.vars.generators."password-${username}".files.hash.path;
      initialPassword = lib.mkIf (!useClanPassword) username;
      isNormalUser = true;
      openssh.authorizedKeys = {
        keyFiles = [ ./id_ed25519.pub ];
        keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHuFXsRjS7vLNc9uBAGJp5hQtryVrenkSSgiXbUstHnM oppo-a78"
        ];
      };
    };

    sops.secrets."${username}-ssh-private-key" = lib.mkIf config.features.sops.enable {
      key = "ssh-private-key";
      mode = "0600";
      owner = username;
      path = "${config.users.users.${username}.home}/.ssh/id_ed25519";
      sopsFile = ./secrets.yaml;
    };
  };

  options.features.users.${username}.enable = lib.mkOption {
    default = true;
    description = "Enable user ${username}.";
    type = lib.types.bool;
  };
}
