_: {
  flake.modules = {
    homeManager.default =
      {
        config,
        lib,
        osConfig,
        ...
      }:
      lib.mkIf osConfig.features.vim.enable {
        programs.vim = {
          enable = true;
          extraConfig = ''
            if !isdirectory('${config.xdg.stateHome}/vim')
              call mkdir('${config.xdg.stateHome}/vim', 'p', 0700)
            endif
            set viminfofile=${config.xdg.stateHome}/vim/viminfo
          '';
        };
      };

    nixos.default =
      {
        config,
        lib,
        ...
      }:
      {
        config = lib.mkIf config.features.vim.enable {
          preservation.preserveAt."/persist".users = config.features.preservation.perUser (
            { relativePath, user, ... }:
            {
              directories = [
                "${relativePath user.xdg.stateHome}/vim"
              ];
            }
          );
        };

        options.features.vim.enable = lib.mkOption {
          default = false;
          description = "Enable Vim (Vi IMproved, a programmers text editor).";
          type = lib.types.bool;
        };
      };
  };
}
