{
  lib,
  pkgs,
  config,
  ...
}:
with lib; let
  cfg = config.programs.gui.browsers.brave;
in {
  options.programs.gui.browsers.brave = {
    enable = mkEnableOption "Wether or not to enable brave browser.";
  };

  config = mkIf cfg.enable {
    programs.chromium = {
      enable = true;
      package = pkgs.brave;
      
      # TODO: add extensions config files with home.file or xdg.configFile
      extensions = [
        { id = "nngceckbapebfimnlniiiahkandclblb"; } # bitwarden
        { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; } # darkreader
        { id = "mnjggcdmjocbbbhaepdhchncahnbgone"; } # sponsorblock
        { id = "gebbhagfogifgggkldgodflihgfeippi"; } # return-youtube-dislikes
        { id = "acmacodkjbdgmoleebolmdjonilkdbch"; } # rabby wallet
        { id = "iadbdpnoknmbdeolbapdackdcogdmjpe"; } # addy_io
      ];
    };
  };
}
