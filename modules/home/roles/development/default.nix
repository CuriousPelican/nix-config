{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.development;
in {
  options.roles.development = {
    enable = mkEnableOption "Enable development configuration";
  };

  config = mkIf cfg.enable {
    programs = {
      cli.tools = {
        lazygit.enable = true;
      };

      gui.editors.vscodium = {
        enable = true;
        declarativeConfig = true;
      };
    };

    home.packages = with pkgs; {
      devenv
    };
  };
}
