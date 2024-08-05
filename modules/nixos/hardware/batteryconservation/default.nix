{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.hardware.batteryconservation;
in {
  options.hardware.batteryconservation = {
    enable = mkEnableOption "Whether or not to enable battery conservation script.";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.writeShellScriptBin "batteryconservation" ''
	function print_help() {
		    printf "\
	Usage: battery-conservation [OPTION]\n\
	\n\
	Options:\n\
	    -h  Print help information.\n\
	    -y  Turn battery conservation on (yes).\n\
	    -n  Turn battery conservation off (no).\n\
	    -s  See battery conservation status.\n"
	}

	file_path="/sys/bus/platform/drivers/ideapad_acpi/VPC2004*/conservation_mode"

	while getopts 'hsyn' OPTION
	do
	    case "$OPTION" in
		h)
		    print_help
		    exit 0
		    ;;
		s)
		    status=$(bash -c "cat $file_path")

		    if [ "$status" = "0" ]; then
		        echo "Off"
		    elif [ "$status" = "1" ]; then
		        echo "On"
		    else
		        echo "Unknown"
		    fi

		    exit 0
		    ;;
		y)
		    sudo bash -c "echo 1 > $file_path"
		    exit 0
		    ;;
		n)
		    sudo bash -c "echo 0 > $file_path"
		    exit 0
		    ;;
		?)
		    print_help
		    exit 1
		    ;;
	    esac
	done

	print_help
	exit 1
	''
    ];
  };
}
