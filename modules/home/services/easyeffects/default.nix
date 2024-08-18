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
  options.services.custom.easyeffects = {
    enable = mkEnableOption "Wether or not to enable easyeffects.";
  };

  config = mkIf cfg.enable {
    # TODO: wait for E0282 fix (build failure with rust 1.80)
    services.easyeffects.enable = false;
  };
}
