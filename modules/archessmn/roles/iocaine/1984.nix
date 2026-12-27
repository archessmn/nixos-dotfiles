{ stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation {
  pname = "archive.org_1984.txt";
  version = "latest";
  src = fetchurl {
    url = "https://archive.org/download/GeorgeOrwells1984/1984_djvu.txt";
    hash = "sha256-ldFTLJZYMkRJpqFTMLabl8F/NeRloaSU6s1MeitU88k=";
  };
  dontUnpack = true;
  installPhase = ''
    grep -v "Free eBooks at Planet eBook.com" $src \
      >$out
  '';
}
