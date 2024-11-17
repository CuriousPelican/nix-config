{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.git;
in {
  options.programs.cli.tools.git = with types; {
    enable = mkEnableOption "Whether or not to enable git.";
    email = mkOpt (nullOr str) "curiouspelican@noreply.codeberg.org" "The email to use with git.";
    name = mkOpt (nullOr str) "CuriousPelican" "Name to use for git";
  };

  config = mkIf cfg.enable {
    programs.git = {
      enable = true;
      userName = cfg.name;
      userEmail = cfg.email;

      delta = {
        # TODO: wait for 0.18 fixing E0282 (build failure with rust 1.80)
        enable = false;
        options = {
          #dark = true;
          #features = mkForce "decorations side-by-side navigate";
          line-numbers = true;
          navigate = true;
          side-by-side = true;
        };
      };

      extraConfig = {
        pull.rebase = false;
        core = {
          editor = "vim";
          # pager = "delta"; # already set by git.delta
        };
        color = {
          ui = true;
        };
        init = {
          defaultBranch = "main";
        };
      };
    };
  };
}
