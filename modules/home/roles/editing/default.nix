{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.editing;
in {
  options.roles.editing = {
    enable = mkEnableOption "Enable editing (photo, video, ...) configuration";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      darktable # may need to run a darktable-cltest command for opengl acceleration
      # davinci-resolve-studio # enable amd_opencl in nixos hardware.gpu.amd_opencl
      gimp
      lmms
      obs-studio
      tenacity
      yt-dlp
    ];

    programs.gui.patched-davinci.enable = true;
  };
}
