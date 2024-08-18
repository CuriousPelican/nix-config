{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.gnome;
in {
  options.roles.desktop.gnome = {
    enable = mkEnableOption "enable gnome DE";
  };

  config = mkIf cfg.enable {
    services.custom.kdeconnect.enable = lib.mkForce false;

    home.packages = with pkgs; [
      gnome-tweaks
      dconf-editor

      gnomeExtensions.forge # tiling window manager
      gnomeExtensions.appindicator # systray icons
      # gnomeExtensions.just-perfection # many custom settings
      gnomeExtensions.gsconnect
      gnomeExtensions.caffeine
      gnomeExtensions.clipboard-indicator

      # installed with gnome-shell-extensions
      # gnomeExtensions.launch-new-instance
      # gnomeExtensions.user-themes
    ];

    dconf.settings = {
      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = config.system.xdg.terminal;
      };

      "org/gnome/desktop/interface" = {
        enable-hot-corners = false;
      };

      "org/gnome/mutter".experimental-features = [ "scale-monitor-framebuffer" ];
      #"org/gnome/desktop/interface".scaling-factor = 2;
      "org/gnome/desktop/interface".text-scaling-factor = 1.3;

      "org/gnome/shell" = {
        disable-user-extensions = false;

        enabled-extensions = [
          #"forge@jmmaranan.com"
          "appindicatorsupport@rgcjonas.gmail.com"
          "gsconnect@andyholmes.github.io"
          "caffeine@patapon.info"
          "clipboard-indicator@tudmotu.com"
          "user-theme@gnome-shell-extensions.gcampax.github.com" # default with stylix
        ];
      };

      "org/gnome/shell/extensions/appindicator" = {
        legacy-tray-enabled = true;
      };
    };
  };
}
