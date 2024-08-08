{
  config,
  lib,
  ...
}:
with lib;
with lib.nixicle; let
  cfg = config.programs.cli.tools.bottom;
in {
  options.programs.cli.tools.bottom = {
    enable = mkEnableOption "Whether or not to enable bottom, modern alternative to top.";
  };

  config = mkIf cfg.enable {
    programs.bottom = {
      enable = true;
    };
  };
}
