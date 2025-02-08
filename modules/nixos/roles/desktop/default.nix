{
  lib,
  config,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop;
in {
  options.roles.desktop = {
    enable = mkEnableOption "Enable desktop configuration.";
  };

  config = mkIf cfg.enable {
    # boot.binfmt.emulatedSystems = ["aarch64-linux"];

    roles.common.enable = true;

    roles.desktop.wayland.enable = true;

    hardware = {
      audio.enable = true;
      audio.noisetorch = true;
      bluetoothctl.enable = true;
      # bluetoothctl.blueman = true; # nothing to do there
      electronics.enable = true;
      electronics.adb = true;
      printing.enable = true;
    };

    services.custom = {
      flatpak.enable = true;
      samba.enable = true;
      syncthing.enable = true;
      tailscale.enable = true;
      tailscale.role = "client";
      wireshark.enable = true;
      virtualisation.podman.enable = true;
    };

    system = {
      boot.plymouth = true;
    };

    user = {
      name = "curious";
    };
  };
}

