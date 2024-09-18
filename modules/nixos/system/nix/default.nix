{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.nix;
in {
  options.system.nix = with types; {
    enable = mkEnableOption "Whether or not to manage nix configuration.";
    gcEnable = mkBoolOpt false "Whether to enable gc (also managed by nh).";
    gcTime = mkOpt str "60d" "Time for the --delete-older-than argument of the gc.";
  };

  config = mkIf cfg.enable {
    nix = {
      settings = {
        trusted-users = ["@wheel" "root"];
        auto-optimise-store = lib.mkDefault true;
        use-xdg-base-directories = true; # unclear: https://github.com/NixOS/nix/issues/1079
        experimental-features = lib.mkForce ["nix-command" "flakes"];
#        system-features = ["kvm" "big-parallel" "nixos-test" "benchmark"]; # default
      };

      gc = {
        automatic = cfg.gcEnable;
        dates = "weekly";
        options = "--delete-older-than ${cfg.gcTime}";
      };
    };

    system.autoUpgrade.channel = "https://nixos.org/channels/nixos-unstable/";

    # for nix shell (remember to use --impure tag)
    environment.sessionVariables.NIXPKGS_ALLOW_UNFREE = 1;

    # enables backing up existing files instead of erroring if conflicts exist
    home-manager.backupFileExtension = "backup";
    environment.sessionVariables.HOME_MANAGER_BACKUP_EXT = "backup";

    home-manager = {
      useGlobalPkgs = true; # default with snowfall-lib v3
      useUserPackages = true; # install user pkgs to /etc/profiles (same location as users.users.<name>.packages)
    };
  };
}

