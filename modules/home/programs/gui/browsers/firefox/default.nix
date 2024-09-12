{
  lib,
  pkgs,
  config,
  inputs,
  ...
}:
with lib;
with lib.custom; let
  cfg = config.programs.gui.browsers.firefox;
  secretspath = builtins.toString inputs.mysecrets;
in {
  options.programs.gui.browsers.firefox = with types; {
    enable = mkEnableOption "Wether or not to enable firefox browser.";

    search = mkOpt attrs {
      default = "DuckDuckGo";
      privateDefault = "DuckDuckGo";
      force = true;
    } "Search configuration";

    # TODO: add extensions config files with home.file or xdg.configFile
    extensions = mkOpt (listOf package) (with pkgs.nur.repos.rycee.firefox-addons; [
      bitwarden
      darkreader
      ublock-origin
      sponsorblock
      return-youtube-dislikes
      addy_io
      multi-account-containers
    ]) "Extensions to install";

    policies = mkOpt attrs {
      DisableFirefoxStudies = true;
      DisableFirefoxAccounts = false;
      DisablePocket = true;
      DisableTelemetry = true;
      FirefoxHome = {
        Pocket = false;
        SponsoredPocket = false;
        Snippets = false;
        SponsoredTopSites = false;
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
        "bing@search.mozilla.org".installation_mode = "blocked";
        "wikipedia@search.mozilla.org".installation_mode = "blocked";
        "qwant@search.mozilla.org".installation_mode = "blocked";
        "google@search.mozilla.org".installation_mode = "blocked";
      };
    } "Policies to apply to firefox";
  };

  config = mkIf cfg.enable {
    programs.firefox = {
      enable = true;

      # Applied to all profiles, https://mozilla.github.io/policy-templates
      inherit (cfg) policies;

      profiles.default = {
        isDefault = false;
        id = 0; # default & enforce default profile
        name = "Default";
        inherit (cfg) extensions search;
      };

      profiles.betterfox = {
        isDefault = true;
        id = 1;
        name = "Betterfox";
        inherit (cfg) extensions search;
        extraConfig = builtins.readFile ./betterfox_user.js;
        # Not used, firefox account instead
        # settings = {
        #   "browser.bookmarks.file" = "${secretspath}/bookmarks.html";
        #   "browser.places.importBookmarksHTML" = true;
        # };
      };
    };
  };
}
