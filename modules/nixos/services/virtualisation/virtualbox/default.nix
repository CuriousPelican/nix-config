# TODO: automate more with authkey & extrargs ?
{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.services.custom.virtualisation.virtualbox;
#   loginServer = "tailscale.${config.sops.secrets.baseDomain.path}"; # useless, only applied in tailscale up
in {
  options.services.custom.virtualisation.virtualbox = with types; {
    enable = mkEnableOption "Enable virtualbox client.";
  };

  config = mkIf cfg.enable {
    virtualisation.virtualbox.host = {
      enable = true;
      enableExtensionPack = true; # unfree
    };
    users.users.${config.user.name}.extraGroups = [ "vboxusers" ];
  };
}

