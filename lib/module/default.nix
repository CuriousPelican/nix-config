{lib, ...}:
with lib; rec {
  ## Create a NixOS module option.
  ## lib.mkOpt nixpkgs.lib.types.str "Default" "Description of option."
  mkOpt = type: default: description:
    mkOption {inherit type default description;};

  ## Create a NixOS module option without a description.
  ## lib.mkOpt' nixpkgs.lib.types.str "Default"
  mkOpt' = type: default: mkOpt type default null;

  ## Create a boolean NixOS module option.
  ## lib.mkBoolOpt true "Description of option."
  mkBoolOpt = mkOpt types.bool;

  ## Create a boolean NixOS module option without a description.
  ## lib.mkBoolOpt true
  mkBoolOpt' = mkOpt' types.bool;
}

