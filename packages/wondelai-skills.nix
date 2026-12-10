{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "0-unstable-2026-11-30";
  src = fetchFromGitHub {
    owner = "wondelai";
    repo = "skills";
    rev = "436074a61568d7805e94607bdedec4a73784a6da";
    hash = "sha256-Sjok1alYnm/1xh33pjMdZ43hnygBmAj9bpNnuvMXB8M=";
  };
in
stdenv.mkDerivation {
  pname = "wondelai-skills";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    mkdir -p "''${out}/share/skills"
    for d in */; do
      if [ -f "$d/SKILL.md" ]; then
        cp -r "$d" "''${out}/share/skills/"
      fi
    done
  '';

  meta = {
    description = "Agent skills for product, design, and engineering";
    homepage = "https://github.com/wondelai/skills";
    license = lib.licenses.mit;
  };
}
