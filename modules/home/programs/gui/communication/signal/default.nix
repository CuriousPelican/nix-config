{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.communication.signal;
in {
  options.programs.gui.communication.signal = {
    enable = mkEnableOption "Whether or not to enable signal desktop.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ signal-desktop ];
  };
}
