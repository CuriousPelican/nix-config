{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    # ./disks.nix
  ];

  hardware.battery.enable = true;

  roles = {
    gaming.enable = true;

    desktop = {
      enable = true;
      gnome.enable = true;
    };
  };

  services.custom = {
    virtualisation.virtualbox.enable = true;
    wireshark.enable = true;
  };

  networking.hostName = "nova";

  boot = {
    # supportedFilesystems = lib.mkForce ["btrfs"];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  system.stateVersion = "23.11";
}

