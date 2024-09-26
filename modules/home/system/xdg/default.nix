{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.system.xdg;

  # Where are stored .desktop & mimeapps lists https://wiki.archlinux.org/title/XDG_MIME_Applications#mimeapps.list
  # remember to check $XDG_CONFIG_HOME/mimeapps.list to potentially update this file
  # pro tip: gnome use default will edit the file with correct .desktop & use nix-index (nix-locate command)
  browser = [ "firefox.desktop" ];
  editor = [ "codium.desktop" ];
  excel = [ "onlyoffice-desktopeditors.desktop" "libreoffice-calc.desktop" ];
  fileManager = [ "org.gnome.Nautilus.desktop" ];
  image = [ "org.gnome.Loupe.desktop" ];
  mail = [ "thunderbird.desktop" ];
  powerpoint = [ "onlyoffice-desktopeditors.desktop" "libreoffice-impress.desktop" ];
  terminal = [
    "kitty.desktop"
#    "alacritty.desktop"
  ];
  video = [ "vlc.desktop" ];
  word = [ "onlyoffice-desktopeditors.desktop" "libreoffice-writer.desktop" ];

  # XDG MIME types
  # nice list: https://stackoverflow.com/questions/4212861/what-is-a-correct-mime-type-for-docx-pptx-etc#4212908
  associations = {
    "application/json" = editor;
    "application/pdf" = browser;
    "application/rss+xml" = editor;
    "application/vnd.ms-excel" = excel;
    "application/vnd.ms-powerpoint" = powerpoint;
    "application/vnd.ms-word" = word;
    "application/vnd.oasis.opendocument.database" = [ "libreoffice-base.desktop" ];
    "application/vnd.oasis.opendocument.formula" = [ "libreoffice-math.desktop" ];
    "application/vnd.oasis.opendocument.graphics" = [ "libreoffice-draw.desktop" ];
    "application/vnd.oasis.opendocument.graphics-template" = [ "libreoffice-draw.desktop" ];
    "application/vnd.oasis.opendocument.presentation" = powerpoint;
    "application/vnd.oasis.opendocument.presentation-template" = powerpoint;
    "application/vnd.oasis.opendocument.spreadsheet" = excel;
    "application/vnd.oasis.opendocument.spreadsheet-template" = excel;
    "application/vnd.oasis.opendocument.text" = word;
    "application/vnd.oasis.opendocument.text-master" = word;
    "application/vnd.oasis.opendocument.text-template" = word;
    "application/vnd.oasis.opendocument.text-web" = word;
    "application/vnd.openxmlformats-officedocument.presentationml.presentation" = powerpoint;
    "application/vnd.openxmlformats-officedocument.presentationml.slideshow" = powerpoint;
    "application/vnd.openxmlformats-officedocument.presentationml.template" = powerpoint;
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = excel;
    "application/vnd.openxmlformats-officedocument.spreadsheetml.template" = excel;
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = word;
    "application/vnd.openxmlformats-officedocument.wordprocessingml.template" = word;
    "application/vnd.stardivision.calc" = excel;
    "application/vnd.stardivision.draw" = [ "libreoffice-draw.desktop" ];
    "application/vnd.stardivision.impress" = powerpoint;
    "application/vnd.stardivision.math" = [ "libreoffice-math.desktop" ];
    "application/vnd.stardivision.writer" = word;
    "application/vnd.sun.xml.base" = [ "libreoffice-base.desktop" ];
    "application/vnd.sun.xml.calc" = excel;
    "application/vnd.sun.xml.calc.template" = excel;
    "application/vnd.sun.xml.draw" = [ "libreoffice-draw.desktop" ];
    "application/vnd.sun.xml.draw.template" = [ "libreoffice-draw.desktop" ];
    "application/vnd.sun.xml.impress" = powerpoint;
    "application/vnd.sun.xml.impress.template" = powerpoint;
    "application/vnd.sun.xml.math" = [ "libreoffice-math.desktop" ];
    "application/vnd.sun.xml.writer" = word;
    "application/vnd.sun.xml.writer.global" = word;
    "application/vnd.sun.xml.writer.template" = word;
    "application/vnd.wordperfect" = word;
    "application/x-extension-htm" = browser;
    "application/x-extension-html" = browser;
    "application/x-extension-ics" = mail;
    "application/x-extension-m4a" = video;
    "application/x-extension-mp4" = video;
    "application/x-extension-shtml" = browser;
    "application/x-extension-xht" = browser;
    "application/x-extension-xhtml" = browser;
    "application/x-flac" = video;
    "application/x-matroska" = video;
    "application/x-netshow-channel" = video;
    "application/x-quicktime-media-link" = video;
    "application/x-quicktimeplayer" = video;
    "application/x-shellscript" = editor;
    "application/x-smil" = video;
    "application/xhtml+xml" = browser;
    "application/xml" = editor;
    "application/x-zerosize" = editor;
    "application/zip" = [ "org.gnome.FileRoller.desktop" ];
    "audio/*" = video;
    "image/*" = image;
    "image/avif" = image;
    "image/bmp" = image;
    "image/gif" = image;
    "image/heic" = image;
    "image/jpeg" = image;
    "image/jpg" = image;
    "image/jxl" = image;
    "image/png" = image;
    "image/svg+xml-compressed" = image;
    "image/svg+xml" = image;
    "image/tiff" = image;
    "image/vnd-ms.dds" = image;
    "image/vnd.microsoft.icon" = image;
    "image/vnd.radiance" = image;
    "image/webp" = image;
    "image/x-dds" = image;
    "image/x-exr" = image;
    "image/x-portable-anymap" = image;
    "image/x-portable-bitmap" = image;
    "image/x-portable-graymap" = image;
    "image/x-portable-pixmap" = image;
    "image/x-qoi" = image;
    "image/x-tga" = image;
    "inode/directory" = fileManager;
    "message/rfc822" = mail;
    "text/*" = editor;
    "text/calendar" = mail;
    "text/x-c++src" = editor;
    "text/html" = browser;
    "text/plain" = editor;
    "video/*" = video;
    "x-scheme-handler/about" = browser;
    "x-scheme-handler/anytype" = [ "anytype.desktop" ];
    "x-scheme-handler/chrome" = browser;
    "x-scheme-handler/discord" = [ "vesktop.desktop" ];
    "x-scheme-handler/ftp" = browser;
    "x-scheme-handler/http" = browser;
    "x-scheme-handler/https" = browser;
    "x-scheme-handler/mailto" = mail;
    "x-scheme-handler/mid" = mail;
    "x-scheme-handler/terminal" = terminal;
    "x-scheme-handler/unknown" = browser;
    "x-scheme-handler/webcal" = mail;
    "x-scheme-handler/webcals" = mail;
    "x-www-browser" = browser;
  };
in {
  options.system.xdg = with types; {
    enable = mkEnableOption "Wether or not to manage xdg env, dirs & default apps.";
    terminal = mkOpt str "kitty" "Name of default terminal emulator command.";
    shell = mkOpt str "fish" "Name of the default shell command.";
  };

  config = mkIf cfg.enable {
    xdg = {
      # enable following env
      # XDG_CACHE_HOME = xdg.cacheHome;
      # XDG_CONFIG_HOME = xdg.configHome; (~/.config by default)
      # XDG_DATA_HOME = xdg.dataHome;
      # XDG_STATE_HOME = xdg.stateHome;
      enable = true;

      # Default apps
      mimeApps = {
        enable = true;
        defaultApplications = associations;
        associations.added = associations;
      };
      # Getting rid of overwriting error, see there:
      # https://discourse.nixos.org/t/home-manager-and-the-mimeapps-list-file-on-plasma-kde-desktops/37694
      configFile."mimeapps.list".force = true;

      userDirs = {
        # enable this kind of env: XDG_DESKTOP_DIR = xdg.userDirs.desktop;
        enable = true;
        createDirectories = true;
        extraConfig = {
          XDG_SCREENSHOTS_DIR = "${config.xdg.userDirs.pictures}/Screenshots";
        };
      };
    };
  };
}
