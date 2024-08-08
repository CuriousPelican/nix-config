{
  pkgs,
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.comma;
in
{
  options.programs.cli.tools.comma = {
    enable = mkBoolOpt false "Whether or not to enable comma, run almost ANY command from a nix shell.";
  };

  config = mkIf cfg.enable {
    programs = {
      nix-index-database.comma.enable = true;
      nix-index = {
        enable = true;
      };
    };
  };
}
