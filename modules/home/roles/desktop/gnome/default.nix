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
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
        binding = "<Super>Return";
        command = config.system.xdg.terminal;
        name = "Open Terminal";
      };

      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = config.system.xdg.terminal;
      };

      "org/gnome/desktop/interface" = {
        enable-hot-corners = false;
      };

      "org/gnome/shell" = {
        disable-user-extensions = false;

        enabled-extensions = [
          "forge@jmmaranan.com"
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
