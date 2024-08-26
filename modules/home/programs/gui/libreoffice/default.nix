# TODO: configure libreoffice with gui and use xdg.configfile for declarative
# https://wiki.documentfoundation.org/UserProfile
{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.libreoffice;
in {
  options.programs.gui.libreoffice = {
    enable = mkEnableOption "Whether or not to enable libreoffice and configure it.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      libreoffice-fresh
      hunspell
      hunspellDicts.en_US
      #hunspellDicts.fr-any
      hunspellDicts.fr-moderne
    ];
  };
}
