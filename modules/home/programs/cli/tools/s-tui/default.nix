{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.s-tui;
in {
  options.programs.cli.tools.s-tui = {
    enable = mkEnableOption "Whether or not to enable s-tui monitor & stress test.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      s-tui
    ];
  };
}
