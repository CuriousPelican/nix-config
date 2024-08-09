{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.zoxide;
in {
  options.programs.cli.tools.zoxide = with types; {
    enable = mkEnableOption "Whether or not to enable zoxide smarter cd.";
  };

  config = mkIf cfg.enable {
    programs.zoxide.enable = true;
  };
}
