{pkgs, ...}:
pkgs.stdenv.mkDerivation {
  name = "custom-davinci-resolve-studio-pkg";
  version = "0.1";

  src = pkgs.davinci-resolve-studio;

  buildInputs = [ pkgs.perl ];

  installPhase = ''
    ls -a

    cd $out/opt/resolve

    la -a

    perl -pi -e 's/\x03\x00\x89\x45\xFC\x83\x7D\xFC\x00\x74\x11\x48\x8B\x45\xC8\x8B/\x03\x00\x89\x45\xFC\x83\x7D\xFC\x00\xEB\x11\x48\x8B\x45\xC8\x8B/g' bin/resolve
    perl -pi -e 's/\x74\x11\x48\x8B\x45\xC8\x8B\x55\xFC\x89\x50\x58\xB8\x00\x00\x00/\xEB\x11\x48\x8B\x45\xC8\x8B\x55\xFC\x89\x50\x58\xB8\x00\x00\x00/g' bin/resolve

    echo -e "LICENSE blackmagic davinciresolvestudio 009599 permanent uncounted\nhostid=ANY issuer=AHH customer=AHH issued=03-Apr-2024\n akey=3148-9267-1853-4920-8173_ck=00 sig=\"00\"\n" > $out/opt/resolve/.license/blackmagic.lic
  '';
}

