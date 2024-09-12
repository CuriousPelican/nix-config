{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.common;
in {
  options.roles.common = {
    enable = mkEnableOption "Enable common configuration.";
  };

  config = mkIf cfg.enable {
    programs = {
      dconf.enable = mkDefault true;
      cli = {
        nh.enable = true;
        nom.enable = true;
      };
    };

    hardware = {
      networking.enable = true;
    };

    security = {
      sops.enable = true;
      ssh.enable = true;
    };

    services = {
      # see nix-locate, ask LLM for help with regex, they're good at it
      # sudo updatedb
      locate.enable = true;
    };

    system = {
      boot.enable = true;
      fonts.enable = true;
      locale.enable = true;
      nix.enable = true;
    };

    styles.stylix.enable = true;
  };
}

