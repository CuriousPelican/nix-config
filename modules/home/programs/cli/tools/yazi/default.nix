{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.yazi;
in {
  options.programs.cli.tools.yazi = with types; {
    enable = mkEnableOption "Whether or not to enable yazi terminal file manager.";
  };

  config = mkIf cfg.enable {
    programs.yazi.enable = true;

    home.packages = with pkgs; [
      imagemagick
      ffmpegthumbnailer
      poppler
      #7zz
      wl-clipboard
      exiftool
    ];

    home.shellAliases = {
      y = mkForce "${getExe config.programs.yazi.package}";
    };
  };

}
