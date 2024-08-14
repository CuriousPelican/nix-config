{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.discord;
in {
  options.programs.gui.discord = {
    enable = mkEnableOption "Whether or not to enable discord with vencord.";
  };

  config = mkIf cfg.enable {
    # TODO: add theme & config file with home.file or xdg.configFile
    home.packages = with pkgs; [ vesktop ];
  };
}
