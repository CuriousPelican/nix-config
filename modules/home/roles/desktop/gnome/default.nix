{
  config,
  pkgs,
  lib,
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
    services.custom.kdeconnect.enable = lib.mkForce false;

    # test for gsconnect
    networking.firewall = {
      allowedTCPPortRanges = [ { from = 1714; to = 1764;} ];
      allowedUDPPortRanges = [ { from = 1714; to = 1764;} ];
    };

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

    dconf.settings = {
      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = config.system.xdg.terminal;
      };

      "org/gnome/desktop/interface".enable-hot-corners = false;

      # focus window when clicking on a file, link, ...
      # not working, using grand-theft-focus
      # "org/gnome/desktop/wm/preferences".auto-raise= true;

      # scaling
      "org/gnome/mutter".experimental-features = [ "scale-monitor-framebuffer" ];
      "org/gnome/desktop/interface".scaling-factor = 1.5;
      "org/gnome/desktop/interface".text-scaling-factor = 1.15;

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
