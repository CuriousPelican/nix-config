{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.anytype;
in {
  options.programs.gui.anytype = {
    enable = mkEnableOption "Enable anytype note taking app.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ anytype ];
  };
}
