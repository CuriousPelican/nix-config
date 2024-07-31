{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.user;
in {
  options.user = with types; {
    name = mkOpt str "curious" "Name of the user's account.";
    extraGroups = mkOpt (listOf str) [] "Groups for the user to be assigned.";
    extraOptions = mkOpt attrs {} "Extra options passed to users.users.<name>";
    # uid = mkOpt (nullOr int) null "Edit uid.";
  };

  config = {
    sops.secrets."hashedPass/${cfg.name}".neededForUsers = true;
    users.mutableUsers = false;
    users.users.${cfg.name} = {
      # initialPassword = "1";
      isNormalUser = true;
      # Already set by isNormalUser
      # home = "/home/${cfg.name}";
      # group = "users";
      # createHome = true;
      
      # Already set with extraOptions
      # inherit (cfg) uid;
      # or (useless since the default is already null)
      # uid = if (cfg.uid != null) then cfg.uid else null;
      # edit: Warning ! Probably doesn't work - see manual
        
      inherit (cfg) name;
      
      hashedPasswordFile = config.sops.secrets."hashedPass/${cfg.name}".path;

      extraGroups = [
        "wheel"
        "video"
        "networkmanager"
        "dialout"
        "kvm"
      ]
      ++ cfg.extraGroups;
      # for pulseaudio "audio" group
    }
    // cfg.extraOptions;
  };
}
