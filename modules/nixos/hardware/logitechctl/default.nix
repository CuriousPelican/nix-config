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
  cfg = config.hardware.logitechctl;
in {
  options.hardware.logitechctl = with types; {
    enable = mkEnableOption "Enable support logitech devices with solaar.";
  };

  imports = with inputs; [
    solaar.nixosModules.default
  ];

  config = mkIf cfg.enable {
    # Enable Solaar: https://github.com/pwr-Solaar/Solaar
    # Alternative to the less powerful & more beautiful piper
    programs.solaar.enable = true;
  };
}

