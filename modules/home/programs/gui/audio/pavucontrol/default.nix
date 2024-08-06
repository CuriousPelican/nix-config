{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.audio.pavucontrol;
in {
  options.programs.gui.audio.pavucontrol = with types; {
    enable = mkEnableOption "Enable pavucontrol audio control gui.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ pavucontrol ];
  };
}
