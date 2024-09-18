# replace all new cli commands nix --> nom
{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.wireshark;
in {
  options.services.custom.wireshark = {
    enable = mkEnableOption "Whether or not to enable wireshark-cli & config adequate groups.";
  };

  config = mkIf cfg.enable {
    programs.wireshark.enable = true;
    users.users.${config.user.name}.extraGroups = [ "wireshark" ];
  };
}

