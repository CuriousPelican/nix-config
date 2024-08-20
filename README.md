# CuriousPelican's NixOS config

Hi ! Welocme on my NixOS repo, containing all my [NixOS](https://nixos.org/manual/nixos/unstable/) & [home-manager](https://nix-community.github.io/home-manager/) configs (except secrets :p) managed through [snowfall-lib](https://snowfall.org/guides/lib/quickstart/).
Feel free to gather inspiration from it (and from the repos I used as inspiration myself, see end of this readme) for your own config !

## TODO

#### Short-term

- check if vscode jupyter installed other extensions
- check if thunderbird still default
- check if container tabs working (& edit betterfox)
- smb discovering ?
- check if bookmarks work
- Build fails with Rust 1.8.0 (E0282), wait for fix (git delta, easyeffects)
- devenv / direnv

#### Long-term

- disko
- virtualization
- libreoffice config
- hyprland
- thunar
- topology & snowflake docs
- improve this readme

## Topology

#### NixOS-side Software

- Gaming-related (steam, xpadneo, xone)
- Syncthing
- Tailscale
- Blueman
- nh, nom
- sops, age, ssh-to-age

## Adding new device

- tailscale login --login-server=https://...
- tailscale up & 100.100.100.100

- syncthing connect to other devices & add them to folders shares

- pass manager: syncthing ID, user ssh & age keys
- add to .sops.yaml host key

### Inspired By

- Haseeb Majid's snowfall dotfiles: https://gitlab.com/hmajid2301/dotfiles
- Khaneliman's snowfall dotfiles: https://github.com/khaneliman/khanelinix/
- IogaMaster's snowfall dotfiles: https://github.com/IogaMaster/dotfiles
