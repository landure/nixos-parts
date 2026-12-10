{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "1.17.1";
  src = fetchFromGitHub {
    owner = "marcus";
    repo = "sidecar";
    tag = "v${version}";
    hash = "sha256-H4ajc3qqtGjJRub/HymeBvL5cUa+jfE9U+p983QSTPU=";
  };
in
stdenv.mkDerivation {
  pname = "sidecar-skills";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    mkdir -p "''${out}/share"
    cp -r ".claude/skills" "''${out}/share/skills"
  '';

  meta = {
    description = "Sidecar agent skills (.claude folder)";
    homepage = "https://github.com/marcus/sidecar";
    license = lib.licenses.mit;
  };
}
