{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.audio.helvum;
in {
  options.programs.gui.audio.helvum = with types; {
    enable = mkEnableOption "Enable helvum audio patchbay gui.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ helvum ];
  };
}
