{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./manual-disks.nix # muttually exclusive with disks.nix
    # ./disks.nix
  ];

  hardware.battery.enable = true;
  hardware.gpu = {
    enable = true;
    amd_gpu = true; # needed for davinci
  };

  roles = {
    gaming.enable = true;

    desktop = {
      enable = true;
      addons.gnome.enable = true;
    };
  };

  networking.hostName = "nova";

  # boot = {
  #   # supportedFilesystems = lib.mkForce ["btrfs"];
  #   kernelPackages = pkgs.linuxPackages_latest;
  # };

  system.stateVersion = "23.11";
}

