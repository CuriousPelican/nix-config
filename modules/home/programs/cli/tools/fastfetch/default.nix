{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.fastfetch;
in {
  options.programs.cli.tools.fastfetch = {
    enable = mkEnableOption "Whether or not to enable fastfetch.";
  };

  config = mkIf cfg.enable {
    programs.fastfetch = {
      enable = true;
    };
  };
}
