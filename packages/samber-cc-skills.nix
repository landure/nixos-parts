{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "2.3.0";
  src = fetchFromGitHub {
    owner = "samber";
    repo = "cc-skills";
    tag = "v${version}";
    hash = "sha256-KNkO820pjpoPi+ZEj8KmK6pdURXUVvWefy2bE9gw4mg=";
  };
in
stdenv.mkDerivation {
  pname = "samber-cc-skills";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    mkdir -p "''${out}/share"
    cp -r "skills" "''${out}/share/skills"
  '';

  meta = {
    description = "Agent skills for coding assistants from samber/cc-skills";
    homepage = "https://github.com/samber/cc-skills";
    license = lib.licenses.mit;
  };
}
