{
  options,
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  # Shorter name to access final settings a user of this (file) module HAS ACTUALLY SET.
  # cfg is a typical convention.
  cfg = config.system.boot;
in {
  options.system.boot = {
    enable = mkEnableOption "Whether or not to enable booting.";
    plymouth = mkEnableOption "Whether or not to enable plymouth boot splash.";
    secureBoot = mkEnableOption "Whether or not to enable secure boot.";
  };

  imports = with inputs; [
    lanzaboote.nixosModules.lanzaboote
  ];

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      efibootmgr
      efitools
      efivar
      fwupd
    ]
    ++ lib.optionals cfg.secureBoot [sbctl];

    # issue with dual boot
    time.hardwareClockInLocalTime = true;

    boot = {
      # if plymouth on
      kernelParams = lib.optionals cfg.plymouth ["quiet" "splash" "loglevel=3" "udev.log_level=0"];
      # initrd.verbose = lib.optionals cfg.plymouth false;
      # consoleLogLevel = lib.optionals cfg.plymouth 0;
      initrd.systemd.enable = true;

      lanzaboote = mkIf cfg.secureBoot {
        enable = true;
        pkiBundle = "/etc/secureboot";
      };

      loader = {
        efi = {
          canTouchEfiVariables = true;
        };

        systemd-boot = {
          enable = !cfg.secureBoot;
          configurationLimit = 20;
          editor = false;
        };
      };

      plymouth = {
        enable = cfg.plymouth;
        # normaly themed by stylix
        # theme = "catppuccin-mocha";
        # themePackages = [(pkgs.catppuccin-plymouth.override {variant = "mocha";})];
      };
    };

    # having no supported devices for now
    # services.fwupd.enable = true;
  };
}

