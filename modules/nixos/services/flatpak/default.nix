{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.flatpak;
in {
  options.services.custom.flatpak = with types; {
    enable = mkEnableOption "Enable flatpaks.";
  };

  config = mkIf cfg.enable {
    services.flatpak.enable = true;
    
    systemd.services.configure-flathub-repo = {
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.flatpak ];
      script = ''
        flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
      '';
    };
    
    environment.systemPackages = with pkgs; [
      # flatpak
      gnome.gnome-software
    ];
  };
}
