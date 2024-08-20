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
        direnv.enable = true;
        lazygit.enable = true;
      };

      gui.editors.vscodium = {
        enable = true;
        declarativeConfig = true;
      };
    };

    nix.registry = {
      templates.flake = github:MordragT/nix-templates;
    };

    home.packages = with pkgs; [
      devenv
    ];
  };
}
