{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "20.7.0";
  src = fetchFromGitHub {
    owner = "sickn33";
    repo = "agentic-awesome-skills";
    tag = "v${version}";
    hash = "sha256-vMfUXqE7PhFtA/evn2q+1YgT0O3/Tiz9Bawu4bnp/ws=";
  };
in
stdenv.mkDerivation {
  pname = "sickn33-agentic-awesome-skills";
  inherit version src;

  installPhase = ''
    mkdir -p "''${out}/share"
    cp -r "skills" "''${out}/share/skills"
    # remove symbolic links.
    rm "''${out}/share/skills/pdf" "''${out}/share/skills/xlsx"
  '';

  meta = {
    description = "Reusable AI agent skills for Claude Code, Codex, Cursor and Gemini CLI";
    homepage = "https://github.com/sickn33/agentic-awesome-skills";
    license = lib.licenses.cc-by-40;
  };
}
