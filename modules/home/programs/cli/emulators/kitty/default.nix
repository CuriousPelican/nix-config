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

      shellIntegration.enableFishIntegration = true;

      # https://sw.kovidgoyal.net/kitty/conf/#keyboard-shortcuts & khanelinix
      keybindings = { };

      # https://sw.kovidgoyal.net/kitty/conf/
      settings = {
        window_padding_width = 10;
        scrollback_lines = 5000;
        show_hyperlink_targets = "no";
        #enable_audio_bell = "yes";
        #copy_on_select = "clipboard";
      }
      // lib.optionalAttrs pkgs.stdenv.isDarwin {
        hide_window_decorations = "titlebar-only";
        macos_option_as_alt = "both";
        macos_custom_beam_cursor = "yes";
        macos_thicken_font = 0;
        macos_colorspace = "displayp3";
      };
    };
  };
}

