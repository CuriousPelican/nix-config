{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.rgb;
in {
  options.hardware.rgb = with types; {
    enable = mkEnableOption "Enable openrgb.";
    motherboard = mkOpt str "amd" "Chose between amd and intel based motherboard for openrgb.";
  };

  config = mkIf cfg.enable {
    # OpenRGB setup
    # https://gitlab.com/CalcProgrammer1/OpenRGB
    services.hardware.openrgb = {
      enable = true;
      inherit (cfg) motherboard;
      package = pkgs.openrgb-with-all-plugins; # enable all plugins
    };
    environment.systemPackages = [ pkgs.i2c-tools ];
  };
}

