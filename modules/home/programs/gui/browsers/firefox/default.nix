{
  lib,
  pkgs,
  config,
  ...
}:
with lib; let
  cfg = config.programs.gui.browsers.firefox;
in {
  options.programs.gui.browsers.firefox = {
    enable = mkEnableOption "Wether or not to enable firefox browser.";

    search = mkOpt attrs {
      default = "DuckDuckGo";
      privateDefault = "DuckDuckGo";
      force = true;

    # TODO: add extensions config files with home.file or xdg.configFile
    extensions = mkOpt (listOf package) (with pkgs.nur.repos.rycee.firefox-addons; [
      bitwarden
      darkreader
      ublock-origin
      sponsorblock
      return-youtube-dislikes
      addy_io
    ]) "Extensions to install";

    policies = mkOpt attrs {
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      FirefoxHome = {
        Pocket = false;
        Snippets = false;
      };
      PasswordManagerEnabled = false;
      UserMessaging = {
        ExtensionRecommendations = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
      };
      ExtensionSettings = {
        "ebay@search.mozilla.org".installation_mode = "blocked";
        "amazondotcom@search.mozilla.org".installation_mode = "blocked";
        };
      };
    } "Policies to apply to firefox";
  };

  config = mkIf cfg.enable {
    programs.firefox = {
      enable = true;
      
      # Applied to all profiles, https://mozilla.github.io/policy-templates
      inherit (cfg) policies;

      profiles.default = {
        name = "Default";
        inherit (cfg) extraConfig extensions search;
      };
      
      profiles.betterfox = {
        name = "Betterfox";
        inherit (cfg) extraConfig extensions search;
        extraConfig = ''
          ${builtins.readFile "./betterfox_user.js"}
        '';
    };
  };
}
