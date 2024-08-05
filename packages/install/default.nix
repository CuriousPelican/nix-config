{
  writeShellScriptBin,
  gum,
  ...
}:
# Taken from: https://github.com/IogaMaster/dotfiles/blob/main/packages/install/default.nix
writeShellScriptBin "install" ''
  ${gum}/bin/gum style --border normal --margin "1" --padding "1 2" --border-foreground 212 "✨ Test dotfiles installer ✨"
  echo "This script will wipe the remote system! (no)"
  ${gum}/bin/gum confirm "Cancel..." && exit

  echo
  echo "✨ Done!!!"
''

