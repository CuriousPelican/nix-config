{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.kdeconnect;

  associations = { # Probably that name, need to check
    "x-scheme-handler/sms" = [ "org.kde.kdeconnect_indicator.desktop" ];
    "x-scheme-handler/tel" = [ "org.kde.kdeconnect_indicator.desktop" ];
  };
in {
  options.services.custom.kdeconnect = with types; {
    enable = mkBoolOpt false "Whether or not to manage kdeconnect";
  };

  config = mkIf cfg.enable {
    # Hide all .desktop, except for org.kde.kdeconnect.settings
    xdg.desktopEntries = {
      "org.kde.kdeconnect.sms" = {
        exec = "";
        name = "KDE Connect SMS";
        settings.NoDisplay = "true";
      };
      "org.kde.kdeconnect.nonplasma" = {
        exec = "";
        name = "KDE Connect Indicator";
        settings.NoDisplay = "true";
      };
      "org.kde.kdeconnect.app" = {
        exec = "";
        name = "KDE Connect";
        settings.NoDisplay = "true";
      };
    };

    xdg.mimeApps = {
      defaultApplications = associations;
      associations.added = associations;
    };

    services.kdeconnect = {
      enable = true;
      indicator = true;
    };
  };
}
