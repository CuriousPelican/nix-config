{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.pulsemixer;
in {
  options.programs.cli.tools.pulsemixer = {
    enable = mkEnableOption "Whether or not to enable pulsemixer.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      pulsemixer
    ];
  };
}
