{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.bitwarden;
in {
  options.programs.gui.bitwarden = {
    enable = mkEnableOption "Enable bitwarden desktop client.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ bitwarden-desktop ];
  };
}
