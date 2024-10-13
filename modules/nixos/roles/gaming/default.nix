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
        package = pkgs.steam.override {
          extraPkgs = p:
            with p; [
              mangohud # use on steam: mangohud %command%
              gamescope
            ];
        };
        gamescopeSession.enable = true;
        dedicatedServer.openFirewall = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        # extraCompatPackages = with pkgs; [
        #   proton-ge-bin
        # ];
      };
    };

    environment.systemPackages = with pkgs; [
		  steamtinkerlaunch # https://github.com/NixOS/nixpkgs/issues/210018
		];
  };
}

