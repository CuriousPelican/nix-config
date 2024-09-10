{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.fonts;
in {
  options.system.fonts = with types; {
    enable = mkEnableOption "Whether or not to manage fonts.";
    fontslist = mkOpt (listOf package) [] "Custom font packages to install.";
  };

  config = mkIf cfg.enable {
    fonts = {
      enableDefaultPackages = true; # set of default fonts, see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/packages.nix
      fontDir.enable = true; # see docs
      packages = with pkgs; [
        # Google No Tofu
        noto-fonts
        # JP, CH, KR
        noto-fonts-cjk-sans
        # Emojis
        noto-fonts-color-emoji
	      # Nerd Fonts
	      (nerdfonts.override { fonts = [
	        "JetBrainsMono"
	        #"FiraCode"
	        #"Monaspace"
	        "NerdFontsSymbolsOnly"
	      ];})
	      # Microsoft corefonts (libreoffice, ...)
	      corefonts
        vistafonts
      ]
      ++ cfg.fontslist;

      fontconfig = {
        defaultFonts =
          let
            common = [
              "JetBrainsMono Nerd Font"
              #"FiraCode Nerd Font"
              #"Monaspice Nerd Font"
              "Symbols Nerd Font"
              "Noto Color Emoji"
            ];
          in
          mapAttrs (name: value: value ++ common) {
            serif = [ "Noto Serif" ];
            sansSerif = [ "Noto Sans" ];
            emoji = [ "Noto Color Emoji" ];
            monospace = [ "JetBrainsMono Nerd Font" ];
          };

        # Default settings
#        enable = true;
#        antialias = true;
#        hinting = {
#          autohint = false;
#          enable = true;
#          style = "slight";
#        };
#        subpixel = {
#          rgba = "rgb";
#          lcdfilter = "light";
#        };
      };
    };
  };
}

