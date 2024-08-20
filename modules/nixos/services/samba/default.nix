{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.samba;
in {
  options.services.custom.samba = with types; {
    enable = mkEnableOption "Enable samba autodiscovery (firewall rules).";
  };

  config = mkIf cfg.enable {
    networking.firewall.extraCommands = ''iptables -t raw -A OUTPUT -p udp -m udp --dport 137 -j CT --helper netbios-ns'';
  };
}
