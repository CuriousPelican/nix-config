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

    home.packages = with pkgs; [
      devenv
      arduino-ide
      platformio-core
      python313
      p7zip
      unrar
    ];

    # nix.registry = {
    #   dev.to = {
    #     type = "github";
    #     owner = "MordragT";
    #     repo = "nix-templates";
    #   };
    #   devext.to = {
    #     type = "github";
    #     owner = "the-nix-way";
    #     repo = "dev-templates";
    #   };
    # };
  };
}
