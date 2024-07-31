# replace all new cli commands nix --> nom
{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.nom;
in {
  options.programs.cli.nom = {
    enable = mkEnableOption "Whether or not to enable nom (nix-output-manager).";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      nix-output-monitor
    ];
  };
}

