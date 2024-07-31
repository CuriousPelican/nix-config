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
    sops-nix.nixosModules.sops
  ];

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      age
      sops
      ssh-to-age
    ];

    sops = {
      defaultSopsFile = "${secretspath}/secrets.yaml"; # if manual & not git "/etc/sops/secrets.yaml"
      defaultSopsFormat = "yaml"; # YAML is the default 
      age = {
        sshKeyPaths= [ "/etc/ssh/ssh_host_ed25519_key" ];
        keyFile = "/var/lib/sops-nix/key.txt"; # will be stored in
        generateKey = true;
      };

      secrets = {
        baseDomain = { };

        "hashedPass/curious" = { };
      };
    };
  };
}

