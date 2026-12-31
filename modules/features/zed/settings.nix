_: {
  flake.modules.homeManager.default =
    {
      lib,
      osConfig,
      ...
    }:
    lib.mkIf osConfig.features.zed.enable {
      programs.zed-editor.userSettings = {
        auto_update = false;
        buffer_font_family = lib.mkIf (osConfig.fonts.fontconfig.defaultFonts.monospace != [ ]) (
          builtins.head osConfig.fonts.fontconfig.defaultFonts.monospace
        );
        buffer_font_features.calt = true;
        collaboration_panel.button = false;
        debugger.button = false;
        disable_ai = true;
        edit_predictions.allow_data_collection = "no";
        ensure_final_newline_on_save = true;
        format_on_save = "on";
        git.inline_blame.enabled = false;
        git_panel = {
          button = false;
          entry_primary_click_action = "file_diff";
          group_by = "staging";
        };
        global_lsp_settings.button = false;
        icon_theme = "Material Icon Theme";
        outline_panel.button = false;
        project_panel = {
          button = false;
          diagnostic_badges = true;
          hide_root = true;
        };
        search.button = false;
        status_bar = {
          active_language_button = false;
          cursor_position_button = false;
        };
        tab_bar.show_nav_history_buttons = false;
        telemetry = {
          diagnostics = false;
          metrics = false;
        };
        terminal.button = false;
        theme = lib.mkIf osConfig.features.noctalia.shell.enable {
          dark = "Noctalia Dark";
          light = "Noctalia Light";
        };
        title_bar.show_sign_in = false;
        toolbar = {
          breadcrumbs = false;
          quick_actions = false;
        };
        ui_font_family = lib.mkIf (osConfig.fonts.fontconfig.defaultFonts.sansSerif != [ ]) (
          builtins.head osConfig.fonts.fontconfig.defaultFonts.sansSerif
        );
        vim.toggle_relative_line_numbers = true;
        vim_mode = true;
      };
    };
}
