{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  secretspath = builtins.toString inputs.mysecrets;

  cfg = config.roles.desktop.addons.nautilus;
in {
  options.roles.desktop.addons.nautilus = with types; {
    enable = mkEnableOption "enable the gnome file manager";
  };

  config = mkIf cfg.enable {
    dconf.settings = {
      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = config.system.xdg.terminal;
      };
    };

    xdg.configFile."gtk-3.0/bookmarks" = {
      source = secretspath + "/nautilus-bookmarks"; # path object, not str
    };
  };
}

