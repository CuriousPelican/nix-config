{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.gpu;
in {
  options.hardware.gpu = with types; {
    enable = mkEnableOption "Enable & manage GPU support.";
    amd_opencl = mkEnableOption "Enable or disable amd_opencl.";
  };

  config = mkIf cfg.enable {
    hardware.amdgpu.opencl.enable = cfg.amd_opencl;
  };
}
