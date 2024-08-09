{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.starship;
in {
  options.programs.cli.tools.starship = with types; {
    enable = mkEnableOption "Whether or not to enable starship shell prompt.";
  };

  config = mkIf cfg.enable {
    programs.starship.enable = true;
  };
}
