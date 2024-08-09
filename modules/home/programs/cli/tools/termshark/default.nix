{
  pkgs,
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.termshark;
in {
  options.programs.cli.tools.termshark = {
    enable = mkEnableOption "Whether or not to enable termshark (cli wrapper for wireshark-cli=tshark).";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      termshark
    ];
  };
}
