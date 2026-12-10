{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "0-unstable-2026-08-12";
  src = fetchFromGitHub {
    owner = "obra";
    repo = "the-elements-of-style";
    rev = "05fc4f0d2b97b7c042dd9949ad658568e4a1324e";
    hash = "sha256-oWypkpVPh4xsz1kVwJW4DqoKD4ohZMhM+26Zw06cdBs=";
  };
in
stdenv.mkDerivation {
  pname = "obra-the-elements-of-style";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    mkdir -p "''${out}/share"
    cp -r "skills" "''${out}/share/skills"
  '';

  meta = {
    description = "Strunk's Elements of Style as a writing skill for AI agents";
    homepage = "https://github.com/obra/the-elements-of-style";
    license = lib.licenses.publicDomain;
  };
}
