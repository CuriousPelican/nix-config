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
    };
  };
}

