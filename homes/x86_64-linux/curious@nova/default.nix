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

  user = {
    enable = true;
    name = "curious";
  };

  home.stateVersion = "23.11";
}
