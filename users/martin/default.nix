{
  config,
  lib,
  ...
}:
let
  email = "57376220+martinstanicio@users.noreply.github.com";
  githubUsername = "martinstanicio";
  initials = "ms";
  name = "Martin Stanicio";
  username = "martin";
in
{
  config = lib.mkIf config.features.users.${username}.enable {
    home-manager.users.${username} = {
      home = {
        homeDirectory = "/home/${username}";
        inherit username;
      };

      programs.git.settings = {
        url.${
          if config.features.ssh.enable then
            "git@github.com:${githubUsername}/"
          else
            "https://github.com/${githubUsername}/"
        }.insteadOf =
          "${initials}:";
        user = { inherit email name; };
      };
    };

    users.users.${username} = {
      description = name;
      extraGroups = [ "wheel" ];
      initialPassword = username;
      isNormalUser = true;
    };
  };

  options.features.users.${username}.enable = lib.mkOption {
    default = true;
    description = "Enable user ${username}.";
    type = lib.types.bool;
  };
}
