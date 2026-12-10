{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  rev = "248b8a4c2574212218cf6b219c9d8c6eca1eefca";
  version = "2026.12.02-04-46-41";
  src = fetchFromGitHub {
    owner = "github";
    repo = "awesome-copilot";
    inherit rev;
    hash = "sha256-M3nw00dMQi+KFzb9GaDO8mPK3jty8yv5C8EssjNSAfc=";
  };
in
stdenv.mkDerivation {
  pname = "github-awesome-copilot";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;
  dontPatch = true;
  dontFixup = true;

  installPhase = ''
    mkdir -p "$out/share"
    cp -r agents cookbook extensions hooks instructions plugins skills "$out/share/"
  '';

  meta = {
    description = "GitHub awesome-copilot contents for AI agents";
    homepage = "https://awesome-copilot.github.com/";
    license = lib.licenses.mit;
  };
}
