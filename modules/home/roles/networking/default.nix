{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.networking;
in {
  options.roles.networking = {
    enable = mkEnableOption "Enable networking configuration";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      dig
      #eddie
      traceroute
      #trayscale
      wireshark
      nmap
      sshuttle
    ];

    home.shellAliases = {
      proxy = mkForce "${getExe pkgs.sshuttle} -r proxy.viarezo.fr 138.195.128.0/19";
    };
  };
}
