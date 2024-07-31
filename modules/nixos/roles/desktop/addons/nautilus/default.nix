{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.roles.desktop.addons.nautilus;
in {
  options.roles.desktop.addons.nautilus = with types; {
    enable = mkEnableOption "Whether to enable the gnome file manager.";
  };

  config = mkIf cfg.enable {
    services.udisks2.enable = mkForce true; # also in gnome
    services.gvfs.enable = mkForce true; # also in gnome

    environment = {
      sessionVariables = {
        NAUTILUS_4_EXTENSION_DIR = mkForce "${config.system.path}/lib/nautilus/extensions-4"; # also in gnome
        GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" (with pkgs.gst_all_1; [ # https://github.com/NixOS/nixpkgs/issues/195936
          gst-plugins-good
          gst-plugins-bad
          gst-plugins-ugly
          gst-libav
        ]);
      };

      systemPackages = with pkgs; [
        nautilus-open-any-terminal
        nautilus-python
        nautilus
      ];
    };

    snowfallorg.users.${config.user.name}.home.config.dconf.settings = {
      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = "kitty";
      };
    };
  };
}

