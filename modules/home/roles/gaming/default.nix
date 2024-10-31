{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.gaming;
in {
  options.roles.gaming = with types; {
    enable = mkEnableOption "Enable the gaming suite.";
  };

  config = mkIf cfg.enable {
    nix.settings = {
      substituters = [
	"https://nix-gaming.cachix.org"
      ];
      trusted-public-keys = [
	"nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      ];
    };

    roles.gaming.addons.mangohud.enable = true;

    home.packages = with pkgs; [
      moonlight-qt
      winetricks
      protontricks
      wineWowPackages.waylandFull
      protonplus

      prismlauncher
      #lutris
      heroic
      bottles
    ];
  };
}

