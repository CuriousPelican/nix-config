{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.easyeffects;
in {
{
  options.custom.easyeffects = {
    enable = mkEnableOption "Wether or not to enable easyeffects.";
  };

  config = mkIf cfg.enable {
    services.easyeffects.enable = true;
    programs.dconf.enable = mkDefault true;
  };
}
