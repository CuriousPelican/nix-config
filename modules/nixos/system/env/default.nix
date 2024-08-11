{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.env;
in {
  options.system.env = {
    enable = mkEnableOption "Whether or not to manage nix configuration";
  };

  config = mkIf cfg.enable {
    environment = {
      # list of XDG directories https://gist.github.com/roalcantara/107ba66dfa3b9d023ac9329e639bc58c
      # defined through home-manager
      sessionVariables = {
        #XDG_CACHE_HOME = "$HOME/.cache";
        #XDG_CONFIG_HOME = "$HOME/.config";
        #XDG_DATA_HOME = "$HOME/.local/share";
        #XDG_BIN_HOME = "$HOME/.local/bin";
        #XDG_STATE_HOME  = "$HOME/.local/state";
      };
    };
  };
}

