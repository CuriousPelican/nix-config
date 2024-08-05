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
  cfg = config.hardware.battery;
in {
  options.hardware.battery = {
    enable = mkEnableOption "Whether or not to enable battery optimizations and utils.";
  };

  imports = with inputs; [
    auto-cpufreq.nixosModules.default
  ];

  config = mkIf cfg.enable {
    # Disable GNOMEs power management
    services.power-profiles-daemon.enable = false;
    # Enable thermald (only necessary if on Intel CPUs)
    services.thermald.enable = true;
    # Better scheduling for CPU cycles - seems not to conflict with others
    services.system76-scheduler.settings.cfsProfiles.enable = true;

    # Since autocpu-freq not working
    #environment.systemPackages = [
    #  pkgs.custom.battery-conservation
    #];

# Choose between autocpu-freq, TLP & powertop --autotune !
    # Auto-cpufreq (gui included): https://github.com/AdnanHodzic/auto-cpufreq
    programs.auto-cpufreq.enable = true;
    programs.auto-cpufreq.settings = {
      charger = {
        governor = "performance";
        turbo = "auto";
      };
      battery = {
        governor = "powersave";
        turbo = "auto";
        enable_thresholds = false; # not working for now
        start_threshold = 20; # explanation https://linrunner.de/tlp/settings/battery.html#start-stop-charge-thresh-batx
        stop_threshold = 80;
        ideapad_laptop_conservation_mode = true;
      };
    };
    
    # powertop --auto-tune
    powerManagement.powertop.enable = false;
    # TLP (better than gnomes internal power manager)
    services.tlp = {
      enable = false;
      settings = {
        CPU_BOOST_ON_AC = 1;
        CPU_BOOST_ON_BAT = 1;
        CPU_SCALING_GOVERNOR_ON_AC = "powersave";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      };
    };
  };
}

