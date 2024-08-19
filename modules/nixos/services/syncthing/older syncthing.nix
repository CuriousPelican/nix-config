{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.syncthing;
in {
  options.services.custom.syncthing = with types; {
    enable = mkEnableOption "Enable syncthing.";
    devices = mkOpt (listOf str) [ "ubuntuserver" ] "Devices to syncthing (search under syncthing/devices in secrets).";
    #TODO: Move to device specific ?
    isClient = mkEnableOption "Configures my client shares.";
  };

  config = mkIf cfg.enable {
    services.syncthing = { # default port: 8384
      enable = true;
      openDefaultPorts = true;
      relay.enable = true;
      settings.options.urAccepted = -1;
      
      user = config.user.name;
      group = "users";
      dataDir = "/home/${config.user.name}/.config/syncthing";
      
      overrideDevices = true;
      overrideFolders = cfg.isClient;
      };

    # builds a set "device" = { id = "device-id"; };
    # services.syncthing.settings.devices = lib.genAttrs cfg.devices (name: { id = config.sops.secrets."syncthing/devices/${name}".path; });
    # services.syncthing.settings.devices = {
    #   "ubuntuserver" = { id = config.sops.templates."template-ubuntuserver".content; };
    # };
        
    # nested mkIf seems okay
    services.syncthing.settings.folders = mkIf cfg.isClient {
      # "name" = {
      #   id = "xxxxx-xxxxx"; # Must be same for all devices
      #   path = "path";
      #   inherit (cfg) devices;
      #   versioning = { 
      #     type = "staggered"; 
      #     params = { 
      #       cleanInterval = "3600"; 
      #       maxAge = "15768000";
      #     }; 
      #   };
      # };
      "A-Documents" = {
        id = "1h072-t5t40";
        path = "/home/${config.user.name}/Documents";
        #inherit (cfg) devices;
      };
      "A-Photos" = {
        id = "4dn53-hovpb";
        path = "/home/${config.user.name}/Pictures/Photos";
        #inherit (cfg) devices;
      }; 
    };

    sops.secrets = {
      "syncthing/devices/ubuntuserver" = { }; # owner = config.user.name;
    };
    # Since syncthing doesn't support path for secrets, only content
    # See: https://www.reddit.com/r/NixOS/comments/1draqf1/i_cannot_get_sopsnix_to_import_my_secrets_properly/
    # Edit: not working, will see in the future
    sops.templates = {
      "template-ubuntuserver".content = ''${config.sops.placeholder."syncthing/devices/ubuntuserver"}'';
    };
  };
}

