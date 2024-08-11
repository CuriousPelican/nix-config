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

    hardware = {
      xpadneo.enable = true;
      xone.enable = true;
      # should be set by programs
      graphics.enable = true;
    };

    programs = {
      gamemode.enable = true; # see when running `gamemoded -s`
      gamescope.enable = true;
      steam = {
        enable = true;
        gamescopeSession.enable = true;
        dedicatedServer.openFirewall = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        };
      };

    environment.systemPackages = with pkgs; [
      winetricks
      wineWowPackages.waylandFull
      protonplus
      
      # move to home ?
      mangohud

      prismlauncher
      lutris
      heroic
      bottles
    ];
  };
}

