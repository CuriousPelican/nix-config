{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.monitoring;
in {
  options.roles.monitoring = {
    enable = mkEnableOption "Enable monitoring & perf test configuration";
  };

  config = mkIf cfg.enable {
    programs.cli.tools = {
      bottom.enable = true;
    };
  
    home.packages = with pkgs; [
      corectrl
      kdiskmark
      mission-center
      s-tui
    ];
  };
}
