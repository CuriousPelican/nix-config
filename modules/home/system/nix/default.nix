{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.nix;
in {
  options.system.nix = {
    enable = mkEnableOption "Whether or not to manage nix configuration";
  };

  config = mkIf cfg.enable {
    # will become default
    systemd.user.startServices = "sd-switch";

    programs = {
      home-manager.enable = true;
    };

    xdg.configFile."nixpkgs/config.nix" = {
      source = ./nixpkgs-config.nix;
    };

    # Already set in nh nixos module (+ nothing to do there)
    # home.sessionVariables.FLAKE = "/home/${config.custom.user.name}/dotfiles";

    nix = {
      settings = {
        trusted-substituters = [
          "https://cache.nixos.org"
          "https://nix-community.cachix.org"
          "https://numtide.cachix.org?priority=42"
        ];

        trusted-public-keys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
        ];

        experimental-features = [ "nix-command" "flakes" ];
        warn-dirty = false;
        use-xdg-base-directories = true;
      };
    };
  };
}
