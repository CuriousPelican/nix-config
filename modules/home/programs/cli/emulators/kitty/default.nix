{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.emulators.kitty;
in {
  options.programs.cli.emulators.kitty = {
    enable = mkEnableOption "Wether or not to enable kitty terminal emulator.";
  };

  config = mkIf cfg.enable {
    programs.kitty = {
      enable = true;

      # https://sw.kovidgoyal.net/kitty/conf/#keyboard-shortcuts & khanelinix
      keybindings = { };

      # https://sw.kovidgoyal.net/kitty/conf/
      settings = {
        # Shell
        shell = config.system.xdg.shell;

        # URLs
        url_style = "straight";
        copy_on_select = "clipboard";

        # Bell
        visual_bell_duration = "0.0";
        enable_audio_bell = "yes";
        bell_on_tab = "yes";

        # Window
        remember_window_size = "yes";
        initial_window_width = "90c";
        initial_window_height = "25c";
        window_border_width = 2;
        window_margin_width = 0;
        window_padding_width = 10;
        inactive_text_alpha = "0.35";
        hide_window_decorations = "yes";

        # Tabs
        tab_bar_min_tabs = 1;
        tab_bar_style = "powerline";
        tab_powerline_style = "slanted";

        # Scrollback
        scrollback_lines = 5000;
        wheel_scroll_multiplier = 5;
        touch_scroll_multiplier = 2;
      }
      // lib.optionalAttrs pkgs.stdenv.isDarwin {
        macos_option_as_alt = "both";
        macos_custom_beam_cursor = "yes";
        macos_thicken_font = 0;
        macos_colorspace = "displayp3";
      };
    };
  };
}

