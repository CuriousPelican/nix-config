{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.audio;
in {
  options.hardware.audio = with types; {
    enable = mkEnableOption "Enable or disable hardware audio support.";
    # great gaming headsets support https://github.com/Sapd/HeadsetControl/
    noisetorch = mkBoolOpt true "Enable or disable noisetorch noise supression app (enable by default).";
  };

  config = mkIf cfg.enable {
    hardware.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
      wireplumber.enable = true;
    };
    # Noise Supression Application for PulseAudio or Pipewire
    programs.noisetorch.enable = cfg.noisetorch;

    environment.systemPackages = with pkgs; [
      pavucontrol
      pulsemixer
      helvum
    ];
  };

}

