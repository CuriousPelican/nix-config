{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.bat;
in {
  options.programs.cli.tools.bat = {
    enable = mkEnableOption "Whether or not to enable bat, modern alternative to cat.";
  };

  config = mkIf cfg.enable {
    programs.bat = {
      enable = true;
    };
  };
}
