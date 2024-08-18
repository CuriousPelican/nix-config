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
      bluetoothctl.blueman = true;

      printing.enable = true;
    };

    services.custom = {
      flatpak.enable = true;

      syncthing.enable = true;
      syncthing.role = "client";

      tailscale.enable = true;
      tailscale.role = "client";
    };

    system = {
      boot.plymouth = true;
    };

    user = {
      name = "curious";
    };
  };
}

