# TODO: syncthing support for file (path) based secrets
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
    #TODO: Move to device specific ?
    role = mkOpt str "client" "Configures base shares (id, name, path, ...). Choose between `client` (and nothing else for now).";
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
      
      overrideDevices = false;
      overrideFolders = false;
      };
        
    # nested mkIf seems okay
    services.syncthing.settings.folders = mkIf (cfg.role == "client") {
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
      };
      "A-Photos" = {
        id = "4dn53-hovpb";
        path = "/home/${config.user.name}/Pictures/Photos";
      }; 
    };
  };
}

