{
  lib,
  stdenv,
  fetchFromGitHub,
}:
let
  version = "0-unstable-2026-12-08";
  src = fetchFromGitHub {
    owner = "wshobson";
    repo = "agents";
    rev = "31c8c6b062bfdd68486c5af0792d050ea0157213";
    hash = "sha256-MK/wekVnYDNTv/LwRn+KpUGDXevB+WsFRiqo3JOS73Q=";
  };
in
stdenv.mkDerivation {
  pname = "wshobson-agents";
  inherit version src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    mkdir -p "''${out}/share/skills"
    for skill in plugins/*/skills/*; do
      if [ -d "$skill" ]; then
        cp -r "$skill" "''${out}/share/skills/"
      fi
    done
  '';

  meta = {
    description = "Intelligent automation and multi-agent orchestration for Claude Code";
    homepage = "https://github.com/wshobson/agents";
    license = lib.licenses.mit;
  };
}
