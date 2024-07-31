{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.tailscale;
  loginServer = "tailscale.${config.sops.secrets.baseDomain.path}";
in {
  options.services.custom.tailscale = with types; {
    enable = mkEnableOption "Enable tailscale.";
    role = mkOpt str "client" "Role of the tailscale node (client or server)."; # may try the type enum [ "none" "client" "server" "both" ]
  };

  config = mkIf cfg.enable {
    services.tailscale = {
      enable = true;
      openFirewall = true;
      port = 41641; # 41641 is the default
      useRoutingFeatures = cfg.role; # behaves on NixOS firewall
      # TODO: add --exit-node=${exitNode} if client ?
      extraSetFlags = [
        "--login-server=${loginServer}"
      ]
      ++ lib.optionals (cfg.role == "server") [ "--advertise-exit-node" ];
    };
    environment.systemPackages = with pkgs; [ 
      tailscale # CLI, go to 100.100.100.100 for web gui
    ];
  };
}

