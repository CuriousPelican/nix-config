{
  config,
  lib,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.cli.tools.ssh;
in {
  options.programs.cli.tools.ssh = with types; {
    enable = mkEnableOption "Whether or not to enable ssh";

    extraHosts = mkOption {
      type = types.attrsOf (types.submodule {
        options = {
          hostname = mkOption {
            type = str;
            description = "The hostname or IP address of the SSH host.";
          };
          identityFile = mkOption {
            type = str;
            description = "The path to the identity file for the SSH host.";
          };
        };
      });
      default = {};
      description = "A set of extra SSH hosts.";
      example = literalExample ''
        {
          "codeberg-personal" = {
            hostname = "codeberg.org";
            identityFile = "~/.ssh/id_ed25519_personal";
          };
        }
      '';
    };
  };

  config = mkIf cfg.enable {
    programs.ssh = {
      enable = true;
#      addKeysToAgent = "yes";
      matchBlocks = cfg.extraHosts;
    };
  };
}
