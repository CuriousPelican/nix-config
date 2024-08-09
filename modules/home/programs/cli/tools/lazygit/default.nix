{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.lazygit;
in {
  options.programs.cli.tools.lazygit = {
    enable = mkEnableOption "Whether or not to enable lazygit.";
  };

  config = mkIf cfg.enable {
    programs.lazygit.enable = true;
  };
}
