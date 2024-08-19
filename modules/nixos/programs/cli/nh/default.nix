{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.nh;
in {
  options.programs.cli.nh = {
    enable = mkEnableOption "Whether or not to enable nh.";
  };

  config = mkIf cfg.enable {
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 7d --keep 7"; # nh clean all (keep at least X and all aged less than Y)
      flake = "/home/${config.user.name}/.nix-config/";
    };
  };

}

