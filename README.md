<div align="center">
  <img width="96" src="./images/nixos.png">
  <h1> CuriousPelican's NixOS config </h1>
  <img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/palette/macchiato.png" width="500" />
  <p></p>
  <a href="https://codeberg.org/CuriousPelican/nix-config/stars">
    <img alt="Stargazers" src="https://img.shields.io/gitea/stars/CuriousPelican/nix-config?gitea_url=https%3A%2F%2Fcodeberg.org%2F&style=for-the-badge&labelColor=303446&color=f5bde6">
  </a>
  <a = href="https://codeberg.org/CuriousPelican/nix-config/issues">
    <img alt="Issues" src="https://img.shields.io/gitea/issues/open/CuriousPelican/nix-config?gitea_url=https%3A%2F%2Fcodeberg.org%2F&style=for-the-badge&labelColor=303446&color=c6a0f6">
  </a>
  <a href="https://codeberg.org/CuriousPelican/nix-config/src/branch/main/LICENSE.md">
    <img alt="License" src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=License&message=GPLv3&colorA=303446&colorB=f5a97f&logo=unlicense&logoColor=f5a97f"/>
  </a>
  <a href="https://nixos.wiki/wiki/Flakes" target="_blank">
    <img alt="Nix Flakes Ready" src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=Nix%20Flakes&message=Ready&colorA=303446&colorB=91d7e3&logo=NixOS&logoColor=white">
  </a>
  <a href="https://github.com/snowfallorg/lib" target="_blank">
    <img alt="Built With Snowfall" src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=Built%20With&message=Snowfall&colorA=303446&colorB=8aadf4">
  </a>
  <p></p>
  <img src="./images/screenshots/terminal.png">
  <p> Screenshot updated: not yet :p </p>
  <h4>
    Feel free to gather inspiration from it (and from the repos I used as inspiration myself, see end of this readme) for your own config !
  </h4>
</div>

## 🚀 Features

- Structured to allow multiple **NixOS configurations** (for now, only managing one laptop)
- Theming automated with **stylix**
- **sops-nix** for secrets management with separate private repo to avoid [Harvest now, decrypt later attacks](https://en.wikipedia.org/wiki/Harvest_now%2C_decrypt_later) (see [there](https://unmovedcentre.com/posts/secrets-management/) for an immensely useful tutorial)
- Different environments like **hyprland** (W.I.P) and **gnome**
- Declaratively managed **browser** and **editor**
- DevShell templates and auto switching with **nix-direnv**

## ✅ TODO

<details>
<summary>Short-term</summary>

- Build fails with Rust 1.8.0 (E0282), wait for fix (git delta, easyeffects)
- Issue parsing base16 with stylix, wait for fix (stylix.targets.vim.enable)

<br></details>

<details>

<summary>Long-term</summary>

- follow [platformio status](https://github.com/NixOS/nixpkgs/pull/237313)
- nixai
- swww stylix
- hyprland
- topology & snowflake docs
- scaling still not great

</details>

## 💿 Usage & Installation

<details>
<summary>Install</summary>

- if not already present, on target: `nixos-generate-config --dir "path/to/dir" --no-filesystems` & add that to repo

### Option 1 - Install to remote with disk partitioning (need to have disko import in config) - may work on host system

**Need to be on an OS supporting flakes**

- `echo "my-super-safe-password" >/tmp/secret.key`
  Call nixos-anywhere with disk encryption keys (stored in the installer environment, after kexec but before installation): `nix run github:nix-community/nixos-anywhere -- --disk-encryption-keys /tmp/secret.key /tmp/secret.key --flake .#<machine-name> root@<ip>` **check that /tmp/secret.key doesn't exist on target**
- `nix shell nixpkgs#wipe --command bash -c "wipe /tmp/secret.key"`

on target: eventually **Manage keys**

to update config on remote: `nixos-rebuild switch --flake .#<machine-name> --target-host "root@<ip>"`

<br>

### Option 2 - Install from scratch on host (need to NOT have disko import in config)

- boot on nix live CD & install NixOS with drives config & right user
- configuration.nix: add `nix.settings.experimental-features = [ "nix-command" "flakes" ];` & reboot
- **Manage keys**
- `nixos-rebuild switch --flake .#<machine-name>`

Note about Windows: If installed after, might destroy GPT table. To fix boot ubuntu live & use `gdisk` to recover from backup

<br></details>

<details>

<summary>Manage keys</summary>

- add id_25519 to repo / retreive id_25519
- `git clone git@codeberg.org:CuriousPelican/nix-config.git ~/.nix-config` & same for secrets
- see secrets: derivate host key, retreive/make user key, add them to .sops.yaml & rekey
- pass manager: add user ssh & age keys

<br></details>

<details>

<summary>Post Install</summary>

- `tailscale up --login-server=https://... --accept-routes`
- `tailscale up` & 100.100.100.100

- syncthing connect to other devices & add shares

<br></details>

<details>

<summary>Development environments</summary>

- List all registry entries: `nix registry list`
- Included example devShells templates: `dev` (linked to [MordragT](https://github.com/MordragT/nix-templates) templates) and `devext` (linked to [the-nix-way](https://github.com/the-nix-way/dev-templates))
- List all templates from `dev`: `nix flake show dev`
- Use a template from `dev`: In dir, `nix flake init -t dev#<name>`
- **OR** use [devenv.sh](https://devenv.sh/), it's really nice
- Allow direnv for this dir: In dir, `direnv allow`
- Simply activate once the environment: `nix develop`

</details>

## 🏠 Fleet

| Hostname |            Board            |        CPU         | RAM  |   Primary GPU   | Role | OS  | State |
| :------: | :-------------------------: | :----------------: | :--: | :-------------: | :--: | :-: | :---: |
|  `nova`  | Lenovo IdeaPad Pro 5 14AHP9 | AMD Ryzen 7 8845HS | 32GB | AMD Radeon 780M | 💻️  | ❄️  |  ✅   |

**Legend**

- 🖥️ : Desktop
- 💻️ : Laptop
- ☁️ : Server

## 📱 Apps

| Type        |                                                   Program                                                    |
| :---------- | :----------------------------------------------------------------------------------------------------------: |
| OS          |                                         [NixOS](https://nixos.com/)                                          |
| Fonts       | [JetBrainsMono](https://www.jetbrains.com/lp/mono/) as [Nerd Font](https://www.nerdfonts.com/font-downloads) |
| Colorscheme |                              [Catppuccin Mocha](https://github.com/catppuccin)                               |
| Shell       |                                        [Fish](https://fishshell.com/)                                        |
| Terminal    |                                  [Kitty](https://sw.kovidgoyal.net/kitty/)                                   |
| Prompt      |                                       [Starship](https://starship.rs/)                                       |
| Editor      |                                      [VSCodium](https://vscodium.com/)                                       |
| Browser     |  [Firefox](https://www.mozilla.org/en-US/firefox/) with [Betterfox](https://github.com/yokoffing/BetterFox)  |
| Discord     |                                [Vesktop](https://github.com/Vencord/Vesktop)                                 |

<details>
<summary>NixOS-side Software</summary><br>

- Gaming-related (steam, xpadneo, xone)
- Syncthing
- Tailscale
- Blueman
- nh, nom
- sops, age, ssh-to-age

</details>

## 🖼️ Screenshots

## 👥 Credits & Inspiration

#### Where I got the inspiration for my nix journey (thank you !)

- [Haseeb Majid](https://gitlab.com/hmajid2301/dotfiles) - A really nice & organized snowfall config
- [Khaneliman](https://github.com/khaneliman/khanelinix) - Huge snowfall config, many options
- [IogaMaster](https://github.com/IogaMaster/dotfiles) - Simpler snowfall config, no home-manager, got me into snowfall-lib !
- [notohh](https://github.com/notohh/snowflake) - README
- [HirschBerge](https://github.com/HirschBerge/Public-dots) - Cool not-snowfall config
