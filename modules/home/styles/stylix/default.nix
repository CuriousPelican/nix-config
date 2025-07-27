# WARNING /!\ Edit nixos module in the same way /!\

# See there: https://github.com/danth/stylix/blob/b9de20c76e8d5c13cf2304d23cf589803c311670/docs/src/installation.md#home-manager
# TODO: shared module as in https://github.com/khaneliman/khanelinix/blob/c0657980649e3085580f86ae1ba151b0c1a3111d/modules/nixos/nix/default.nix#L13
{
  options,
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.styles.stylix;
in {
  options.styles.stylix = with types; {
    enable = mkEnableOption "Enable stylix.";
    base16Theme = mkOpt str "catppuccin-mocha.yaml" "Base16 theme to apply."; # https://github.com/tinted-theming/schemes/tree/spec-0.11/base16
    wallpaper = mkOpt str "3kitty.jpg" "Name of the image to choose for the wallpaper.";
  };

  imports = with inputs; [
    stylix.homeManagerModules.stylix
  ];

  config = lib.mkIf cfg.enable {
    
    fonts.fontconfig.enable = true;
    home.packages = with pkgs; [
      nerd-fonts.symbols-only
      open-sans
    ];

    stylix = {
      enable = true;
      autoEnable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/${cfg.base16Theme}";

      image = lib.snowfall.fs.get-file "packages/wallpapers/wallpapers/${cfg.wallpaper}"; # wallpaper, aparently needed

      polarity = "either";

      iconTheme = {
        enable = true;
        package = pkgs.catppuccin-papirus-folders.override {
          flavor = "mocha";
          accent = "lavender";
        };
        dark = "Papirus-Dark";
      };

      cursor = {
        name = "Bibata-Modern-Classic";
        package = pkgs.bibata-cursors;
        size = 24;
      };

      fonts = {
        sizes = {
          terminal = 12;
          applications = 12;
          popups = 12;
        };
        serif = {
          package = pkgs.noto-fonts;
          name = "Noto Serif";
        };
        sansSerif = {
          package = pkgs.noto-fonts;
          name = "Noto Sans";
        };
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font"; # "JetBrainsMono Nerd Font Mono" ?
        };
        emoji = {
          package = pkgs.noto-fonts-emoji;
          name = "Noto Color Emoji";
        };
      };
    };
  };
}
