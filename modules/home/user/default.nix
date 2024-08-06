{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.user;
  home-directory = # no need for a rec set in a let statement, see nix.dev let-in
    if cfg.name == null then
      null
    else if pkgs.stdenv.isDarwin then
      "/Users/${cfg.name}"
    else
      "/home/${cfg.name}";
in {
  options.user = with types; {
    enable = mkEnableOption "Whether to configure the user account.";
    home = mkOpt (nullOr str) home-directory "The user's home directory.";
    name = mkOpt (nullOr str) config.snowfallorg.user.name "The user account.";
  };

  config = mkIf cfg.enable { # mkMerge needed for assertions ?
    assertions = [
      {
        assertion = cfg.name != null;
        message = "custom.user.name must be set";
      }
    ];

    home = {
      homeDirectory = mkDefault cfg.home;
      username = mkDefault cfg.name;
    };
  };
}
