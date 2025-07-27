# WARNING /!\ Edit home-manager module in the same way /!\

# See there: https://github.com/danth/stylix/blob/b9de20c76e8d5c13cf2304d23cf589803c311670/docs/src/installation.md#home-manager
# Eventual solution: shared module as in https://github.com/khaneliman/khanelinix/blob/c0657980649e3085580f86ae1ba151b0c1a3111d/modules/nixos/nix/default.nix#L13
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
  };

  imports = with inputs; [
    stylix.nixosModules.stylix
  ];

  config = lib.mkIf cfg.enable {
    fonts = {
      enableDefaultPackages = true;
      fontDir.enable = true;
      fontconfig = {
        enable = true;
        useEmbeddedBitmaps = true;
      };
    };

    stylix = {
      enable = true;
      autoEnable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/${cfg.base16Theme}";

      # stylix needs to be a NixOS + home-manager module because options differ (eg: boot-related only in NixOS module)
      # this option disables link with home manager config, a link only possible if home-manager isn't installed as standalone
      # with snowfall-lib, home-manager can be used both as a NixOS module and standalone
      homeManagerIntegration.autoImport = false; # import the module in home-manager
      homeManagerIntegration.followSystem = false; # same options as system
    };
  };
}