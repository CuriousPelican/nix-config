{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.comma;
in
{
  options.programs.cli.tools.comma = {
    enable = mkEnableOption "Whether or not to enable comma, run almost ANY command from a nix shell.";
  };

  imports = with inputs; [
    nix-index-database.hmModules.nix-index
  ];

  config = mkIf cfg.enable {
    programs = {
      nix-index-database.comma.enable = true;
      nix-index = {
        enable = true;
      };
    };
  };
}
