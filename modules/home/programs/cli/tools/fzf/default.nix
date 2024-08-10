{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.fzf;
in {
  options.programs.cli.tools.fzf = {
    enable = mkEnableOption "Whether or not to enable fzf (fuzzy finder).";
  };

  config = mkIf cfg.enable {
    programs.fzf = {
      enable = true;
      enableFishIntegration = false;
    };
  };
}
