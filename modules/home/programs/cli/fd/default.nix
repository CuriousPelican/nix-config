{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.fd;
in {
  options.programs.cli.tools.fd = with types; {
    enable = mkEnableOption "Whether or not to enable fd (alternative to find).";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ fd ];
  };
}
