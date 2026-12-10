{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "0-unstable-2026-12-03";
  src = fetchFromGitHub {
    owner = "cursor";
    repo = "plugins";
    rev = "ee0b0d82edfc0b352f78943a4703b7866d0f98e6";
    hash = "sha256-mwxoAhSsoLHByIAa+f4Uh1Hb4LZkareE7grzr71HtDA=";
  };
in
stdenv.mkDerivation {
  pname = "cursor-plugins";
  inherit version src;

  installPhase = ''
    mkdir -p "''${out}/share/skills"
    for skill in */skills/*; do
      if [ -d "$skill" ]; then
        cp -r "$skill" "''${out}/share/skills/"
      fi
    done
  '';

  meta = {
    description = "Curated collection of plugins for Cursor, including skills, rules, MCPs, hooks, and more";
    homepage = "https://github.com/cursor/plugins";
    license = lib.licenses.mit;
  };
}
