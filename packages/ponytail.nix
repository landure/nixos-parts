{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "5.3.3";
  src = fetchFromGitHub {
    owner = "DietrichGebert";
    repo = "ponytail";
    tag = "v${version}";
    hash = "sha256-CY0EifTY0UVc6/FPGVJjEfYEf/8QLsINQmoYYKZYh98=";
  };
in
stdenv.mkDerivation {
  pname = "ponytail";
  inherit version src;

  installPhase = ''
    mkdir -p "''${out}/share"
    cp -r ./ "''${out}/share/"
    # remove unwanted content
    rm -r "''${out}/share/.github"
    rm -r "''${out}/share/assets"
    rm -r "''${out}/share/benchmarks"
    rm -r "''${out}/share/docs"
    rm -r "''${out}/share/examples"
    rm -r "''${out}/share/i18n"
    rm -r "''${out}/share/scripts"
    rm -r "''${out}/share/tests"
    rm "''${out}/share/.gitignore" "''${out}/share/INSTALL.md" "''${out}/share/LICENSE" "''${out}/share/README.md"
  '';

  meta = {
    description = "Makes your AI agent think like the laziest senior dev in the room. The best code is the code you never wrote.";
    homepage = "https://ponytail.dev/";
    license = lib.licenses.mit;
  };
}
