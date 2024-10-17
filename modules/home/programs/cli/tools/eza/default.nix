{
  pkgs,
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.eza;
in
{
  options.programs.cli.tools.eza = {
    enable = mkEnableOption "Whether or not to enable eza.";
  };

  config = mkIf cfg.enable {
    programs.eza = {
      enable = true;
      extraOptions = [
        "--group-directories-first"
        "--header"
      ];
      git = true;
      icons = "auto";
    };

    home.shellAliases = {
      la = mkForce "${getExe config.programs.eza.package} -lah";
      tree = mkForce "${getExe config.programs.eza.package} --tree --icons=always";
    };
  };
}
