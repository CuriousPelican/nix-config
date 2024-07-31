# not in use, commented from hmajid2301's dotfiles

# name = name of the iimage file without extension
# fileName = name of the iimage file with extension
{
  pkgs,
  lib,
  ...
}: let
  images = builtins.attrNames (builtins.readDir ./wallpapers); # list of filenames in directory (here images filenames)
  
  # make a derivation (pkg) associated with image (src)
  mkWallpaper = name: src: let
    fileName = builtins.baseNameOf src; # get the filename (stripes the path)
    pkg = pkgs.stdenvNoCC.mkDerivation { # no gcc
      inherit name src; # src path to image
      dontUnpack = true;
      installPhase = ''
        cp $src $out
      '';
      passthru = {inherit fileName;}; # variable given to derivation object (pkg)
    };
  in
    pkg;
  
  names = builtins.map (lib.snowfall.path.get-file-name-without-extension) images; # list of images paths, remove extention of filenames
  
  wallpapers =
    # https://nix.dev/manual/nix/2.18/language/builtins & noogle
    # makes a set {"name" = derivation associated with it}
    lib.foldl
    (acc: image: let
      name = lib.snowfall.path.get-file-name-without-extension image;
    in
      acc // {"${name}" = mkWallpaper name (./wallpapers + "/${image}");})
    {} # first element of the foldl
    images; # list for the foldl
  
  installTarget = "$out/share/wallpapers";
  installWallpapers =
    builtins.mapAttrs # make a set {"name" = target path}
    (name: wallpaper: ''
      cp ${wallpaper} ${installTarget}/${wallpaper.fileName}
    '')
    wallpapers;

in
  pkgs.stdenvNoCC.mkDerivation {
    name = "wallpapers";
    src = ./wallpapers;
    # cp all files to intallTarget
    installPhase = ''
      mkdir -p ${installTarget}
      find * -type f -mindepth 0 -maxdepth 0 -exec cp ./{} ${installTarget}/{} ';'
    '';
    
    passthru = {inherit names;} // wallpapers;
  }
