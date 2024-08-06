# WARNING /!\ Already set in nixos module, probably useless (to verify) /!\
{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.substituters;
in {
  options.system.substituters = {
    enable = mkEnableOption "Whether or not to manage substituters caches.";
  };

  config = mkIf cfg.enable {
    nix.settings = {
      substituters = [
	"https://cache.nixos.org"
	"https://numtide.cachix.org" # pre-compiled unfree pkgs
	"https://nix-community.cachix.org" # some specific program bins
	"https://nixpkgs-wayland.cachix.org" # some specific program bins
      ];
      trusted-public-keys = [
	"cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
	"numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
	"nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
	"nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
      ];
    };
  };
}

