{
  description = "Curious Pelican's dotfiles";

  inputs = {

    ################################ Core ################################
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
    };
    snowfall-lib = {
      url = "github:snowfallorg/lib";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ################################ Secrets ################################
    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mysecrets = {
      url = "git+ssh://git@codeberg.org/CuriousPelican/nix-secrets.git?shallow=1";
      flake = false;
    };

    ################################ Hardware ################################
    nixgl.url = "github:nix-community/nixGL";
    nixos-hardware = {
      url = "github:nixos/nixos-hardware";
    };
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    auto-cpufreq = {
      url = "github:AdnanHodzic/auto-cpufreq";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    solaar = {
      url = "https://flakehub.com/f/Svenum/Solaar-Flake/*.tar.gz"; # latest stable version
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ################################ Deployment, boot, disks ################################
#    deploy-rs = {
#      url = "github:serokell/deploy-rs";
#      inputs.nixpkgs.follows = "nixpkgs";
#    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-anywhere = {
      url = "github:numtide/nixos-anywhere";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.disko.follows = "disko";
    };
    lanzaboote.url = "github:nix-community/lanzaboote";

    ################################ Style ################################
    stylix.url = "github:danth/stylix";
    # catppuccin.url = "github:catppuccin/nix"; # seems useless as a package with stylix

    ################################ Misc ################################
    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = inputs: let
    lib = inputs.snowfall-lib.mkLib {
      inherit inputs;
      src = ./.;

      snowfall = {
        meta = {
          name = "dotfiles";
          title = "dotfiles";
        };

        namespace = "custom";
      };
    };
  in
    lib.mkFlake {
      inherit inputs;
      src = ./.;

      channels-config = {
        allowUnfree = true;
      };

      overlays = with inputs; [
        nixgl.overlay
        nur.overlay
      ];

      systems.modules.nixos = with inputs; [
        disko.nixosModules.disko
        # with snowfall-lib, home-manager can be used as a NixOS module and standalone
        # this module enables a home-manager update with a system update
        # see there: https://snowfall.org/reference/lib/#home-manager
        home-manager.nixosModules.home-manager
      ];

#      homes.modules = with inputs; [ ];

#      deploy = lib.mkDeploy {inherit (inputs) self;};
    };
}
