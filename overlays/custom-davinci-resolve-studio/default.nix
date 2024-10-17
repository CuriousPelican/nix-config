{inputs, ... }:

final: prev: {
  davinci-resolve-studio = prev.davinci-resolve-studio.overrideAttrs (oldAttrs: rec {
    postInstall = ''
'';
  });
}
