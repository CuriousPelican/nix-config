{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.virtualisation.distrobox;
in {
  options.services.custom.virtualisation.distrobox = {
    enable = mkEnableOption "Enable distrobox";
  };

  config = mkIf cfg.enable {
    services.custom.virtualisation.distrobox.enable = true;

    environment.systemPackages = with pkgs; [
      distrobox
    ];
  };
}
