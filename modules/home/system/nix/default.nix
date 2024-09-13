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
    extraNixSettings = mkEnableOption "Whether or not to enable setting extre nix-related options via home-manager.";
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

    # Already set in nixos module
    nix.settings = mkIf cfg.extraNixSettings {
      auto-optimise-store = lib.mkDefault true;
      experimental-features = ["nix-command" "flakes"];
      use-xdg-base-directories = true;
    };
  };
}
