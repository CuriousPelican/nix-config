{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.patched-davinci;

  patched-davinci = pkgs."davinci-resolve-studio".davinci.overrideAttrs  (old: {
    installPhase = old.installPhase + ''

  });
in {
  options.programs.gui.patched-davinci = {
    enable = mkEnableOption "Enable patched davinci.";
  };

  config = mkIf cfg.enable {
    home.packages = [ patched-davinci ];
  };
}