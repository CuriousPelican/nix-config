{
  lib,
  config,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.engineering;
in {
  options.roles.engineering = {
    enable = mkEnableOption "Enable engineering configuration";
  };

  config = mkIf cfg.enable {

    home.packages = with pkgs; [
      #quartus-prime-lite
      #ciscoPacketTracer8 # annoying as F, better in a nix shell need to:
          # dl, rename
          # prefetch with nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb
          # NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#ciscoPacketTracer8 --impure
          # run packettracer8
    ];
  };
}
