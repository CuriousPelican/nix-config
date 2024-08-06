{
  options,
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.security.sops;
  secretspath = builtins.toString inputs.mysecrets;
in {
  options.security.sops = with types; {
    enable = mkEnableOption "Whether to enable sops for secrets management.";
  };

  imports = with inputs; [
    sops-nix.homeManagerModules.sops
  ];

  config = mkIf cfg.enable {
    sops = {
      defaultSopsFile = "${secretspath}/secrets.yaml"; # if manual & not git "/etc/sops/secrets.yaml"
      defaultSopsFormat = "yaml"; # YAML is the default 
      age = {
        sshKeyPaths= [ "${config.user.home}/.ssh/ssh_host_ed25519_key" ];
        keyFile = "${config.user.home}/.config/sops/age/keys.txt";
        generateKey = true;
      };

      secrets = {
        baseDomain = { };
      };
    };
  };
}

