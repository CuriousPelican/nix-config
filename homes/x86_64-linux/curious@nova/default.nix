{
  pkgs,
  lib,
  ...
}: {

  roles = {
    editing.enable = true;
    engineering.enable = true;
    entertainment.enable = true;
    gaming.enable = true;
    social.enable = true;

    desktop = {
      enable = true;
      gnome.enable = true;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface".scaling-factor = 1.25;
    "org/gnome/desktop/interface".text-scaling-factor = 1.25;
  };

  user = {
    enable = true;
    name = "curious";
  };

  home.stateVersion = "23.11";
}
