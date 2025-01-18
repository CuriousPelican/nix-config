{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.gnome;

  associations = {
    "x-scheme-handler/sms" = [ "org.gnome.Shell.Extensions.GSConnect.desktop" ];
    "x-scheme-handler/tel" = [ "org.gnome.Shell.Extensions.GSConnect.desktop" ];
  };
in {
  options.roles.desktop.gnome = {
    enable = mkEnableOption "enable gnome DE";
  };

  config = mkIf cfg.enable {
    roles.desktop.addons.nautilus.enable = true;

    services.custom.kdeconnect.enable = lib.mkForce false;
    xdg.mimeApps = {
      defaultApplications = associations;
      associations.added = associations;
    };

    home.packages = with pkgs; [
      gnome-tweaks
      dconf-editor
      gnomeExtensions.forge # tiling window manager
      gnomeExtensions.appindicator # systray icons
      # gnomeExtensions.just-perfection # many custom settings
      gnomeExtensions.gsconnect
      gnomeExtensions.caffeine
      gnomeExtensions.clipboard-indicator
      gnomeExtensions.hide-universal-access # hide accessibility icon from bar (due to font scaling)
      gnomeExtensions.grand-theft-focus # remove "window is ready"
      # installed with gnome-shell-extensions
      # gnomeExtensions.launch-new-instance
      # gnomeExtensions.user-themes
    ];

    # TUTORIALS
    # What's dconf & ho to use gsettings: https://askubuntu.com/questions/22313/what-is-dconf-what-is-its-function-and-how-do-i-use-it
    # dconf cheatsheet: https://commandmasters.com/commands/dconf-linux/
    # see what key is modified by gnome tweaks (4eg): https://unix.stackexchange.com/questions/360998/what-files-does-the-gnome-tweak-tool-act-on-when-changing-the-typing-settings
    dconf.settings = {
      # disable hot corners
      "org/gnome/desktop/interface".enable-hot-corners = false;

      # caps lock numbers & altgr config
      "/org/gnome/desktop/input-sources".xkb-options = [ "lv3:ralt_switch" "caps:digits_row" ];

      # focus window when clicking on a file, link, ...
      # not working, using grand-theft-focus
      # "org/gnome/desktop/wm/preferences".auto-raise= true;

      # fractional scaling
      "org/gnome/mutter".experimental-features = [ "scale-monitor-framebuffer" ];

      "org/gnome/shell" = {
        disable-user-extensions = false;

        enabled-extensions = [
          #"forge@jmmaranan.com"
          "appindicatorsupport@rgcjonas.gmail.com"
          "gsconnect@andyholmes.github.io"
          "caffeine@patapon.info"
          "clipboard-indicator@tudmotu.com"
          "hide-universal-access@akiirui.github.io"
          "grand-theft-focus@zalckos.github.com"
          "user-theme@gnome-shell-extensions.gcampax.github.com" # default with stylix
        ];
      };

      "org/gnome/shell/extensions/appindicator" = {
        legacy-tray-enabled = true;
      };
    };
  };
}
