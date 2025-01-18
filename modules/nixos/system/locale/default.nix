{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.locale;
in {
  options.system.locale = {
    enable = mkEnableOption "Whether or not to manage locale settings.";
    localTime = mkBoolOpt true "Whether or not to implement windows dual boot time fix.";
  };

  config = mkIf cfg.enable {
    i18n = {
      defaultLocale = lib.mkDefault "en_US.UTF-8";
      extraLocaleSettings = {
        # locale
        LC_NUMERIC = "en_US.UTF-8";
        LC_ADDRESS = "fr_FR.UTF-8";
        LC_IDENTIFICATION = "fr_FR.UTF-8";
        LC_MEASUREMENT = "fr_FR.UTF-8";
        LC_MONETARY = "fr_FR.UTF-8";
        LC_NAME = "fr_FR.UTF-8";
        LC_PAPER = "fr_FR.UTF-8";
        LC_TELEPHONE = "fr_FR.UTF-8";
        LC_TIME = "fr_FR.UTF-8";
      };
    };
    time.timeZone = "Europe/Paris";
    # solve windows dual boot issues with time
    time.hardwareClockInLocalTime = cfg.localTime;

    # Configure keymap in X11
    # options list: https://gist.github.com/jatcwang/ae3b7019f219b8cdc6798329108c9aee
    services.xserver = {
      xkb.layout = "fr";
      xkb.variant = "azerty";
    };
    # Configure console keymap
    console.useXkbConfig = true;
    #console.keyMap = "fr";
  };
}

