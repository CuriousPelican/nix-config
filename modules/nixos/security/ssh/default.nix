{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.security.ssh;
in {
  options.security.ssh = with types; {
    enable = mkEnableOption "Enable ssh.";
    authorizedKeysNames = mkOpt (listOf str) [] "Public keys to apply (search under ssh/publicKeys in secrets).";
  };

  config = mkIf cfg.enable {
    services.openssh = {
      enable = true;
      ports = [22];

      settings = {
        PasswordAuthentication = false;
        #StreamLocalBindUnlink = "yes";
        #GatewayPorts = "clientspecified";
      };
    };
    
    users.users = {
      # not sure about this map
      ${config.user.name}.openssh.authorizedKeys.keys = lib.map (key: config.sops.secrets."ssh/publicKeys/${key}".path) cfg.authorizedKeysNames;
      # example [ config.sops.secrets."ssh/publicKeys/curious@nova".path ]
    };
    
    sops.secrets = {
        "ssh/publicKeys/curious@nova" = { };
    };
  };
}

