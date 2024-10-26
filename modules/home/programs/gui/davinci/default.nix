{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.davinci;

  davinci-patched = pkgs."davinci-resolve-studio".davinci.overrideAttrs (oldAttrs: rec {
    buildInputs = [ pkgs.perl ];

    installPhase = oldAttrs.installPhase + ''
      perl -pi -e 's/\x74\x11\xe8\x21\x23\x00\x00/\xeb\x11\xe8\x21\x23\x00\x00/g' $out/bin/resolve
    '';
  });

  davinci-resolve-studio-patched = pkgs.buildFHSEnv {
    name = "davinci-resolve-studio-patched";

    targetPkgs = pkgs: with pkgs; [
      davinci-patched
      alsa-lib
      aprutil
      bzip2
      dbus
      expat
      fontconfig
      freetype
      glib
      libGL
      libGLU
      libarchive
      libcap
      librsvg
      libtool
      libuuid
      libxcrypt # provides libcrypt.so.1
      libxkbcommon
      nspr
      ocl-icd
      opencl-headers
      python3
      python3.pkgs.numpy
      udev
      xdg-utils # xdg-open needed to open URLs
      xorg.libICE
      xorg.libSM
      xorg.libX11
      xorg.libXcomposite
      xorg.libXcursor
      xorg.libXdamage
      xorg.libXext
      xorg.libXfixes
      xorg.libXi
      xorg.libXinerama
      xorg.libXrandr
      xorg.libXrender
      xorg.libXt
      xorg.libXtst
      xorg.libXxf86vm
      xorg.libxcb
      xorg.xcbutil
      xorg.xcbutilimage
      xorg.xcbutilkeysyms
      xorg.xcbutilrenderutil
      xorg.xcbutilwm
      xorg.xkeyboardconfig
      zlib
    ];

    extraPreBwrapCmds = ''
      mkdir -p ~/.local/share/DaVinciResolve/license || exit 1
    '';

    extraBwrapArgs = [
      "--bind \"$HOME\"/.local/share/DaVinciResolve/license ${davinci-patched}/.license"
    ];

    runScript = "${pkgs.bash}/bin/bash ${
      pkgs.writeText "davinci-wrapper"
      ''
      export QT_XKB_CONFIG_ROOT="${pkgs.xkeyboard_config}/share/X11/xkb"
      export QT_PLUGIN_PATH="${davinci-patched}/libs/plugins:$QT_PLUGIN_PATH"
      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci-patched}/libs
      ${davinci-patched}/bin/resolve
      ''
    }";

    extraInstallCommands = ''
      mkdir -p $out/share/applications $out/share/icons/hicolor/128x128/apps
      ln -s ${davinci-patched}/share/applications/*.desktop $out/share/applications/
      ln -s ${davinci-patched}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve-studio.png
    '';

    passthru = {
      inherit davinci-patched;
      updateScript = lib.getExe (writeShellApplication {
        name = "update-davinci-resolve";
        runtimeInputs = [ curl jq common-updater-scripts ];
        text = ''
          set -o errexit
          drv=pkgs/applications/video/davinci-resolve/default.nix
          currentVersion=${lib.escapeShellArg davinci.version}
          downloadsJSON="$(curl --fail --silent https://www.blackmagicdesign.com/api/support/us/downloads.json)"

          latestLinuxVersion="$(echo "$downloadsJSON" | jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' | grep -oP 'DaVinci Resolve \K\d+\.\d+(\.\d+)?' | sort | tail -n 1)"
          update-source-version davinci-resolve "$latestLinuxVersion" --source-key=davinci.src

          # Since the standard and studio both use the same version we need to reset it before updating studio
          sed -i -e "s/""$latestLinuxVersion""/""$currentVersion""/" "$drv"

          latestStudioLinuxVersion="$(echo "$downloadsJSON" | jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' | grep -oP 'DaVinci Resolve Studio \K\d+\.\d+(\.\d+)?' | sort | tail -n 1)"
          update-source-version davinci-resolve-studio "$latestStudioLinuxVersion" --source-key=davinci.src
        '';
      });
    };
  };



in {
  options.programs.gui.davinci = {
    enable = mkEnableOption "Enable patched davinci.";
  };

  config = mkIf cfg.enable {
    home.packages = [
      davinci-resolve-studio-patched
    ];
  };
}