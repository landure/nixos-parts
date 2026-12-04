/**
  # dpad

  Terminal UI and CLI for Docker and Podman. Adds live stats, multi-container
  logs, Compose project controls, a reverse-proxy route map, and a full-screen
  TUI while passing unknown commands through to `docker`/`podman`.

  ## 🛠️ Tech Stack

  - [dpad @ GitHub](https://github.com/spar/dpad).
  - [dpad documentation](https://dpad.sh/docs/).
*/
{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:
buildGoModule (final: {
  pname = "dpad";
  version = "0.25.0";

  src = fetchFromGitHub {
    owner = "spar";
    repo = "dpad";
    tag = "v${final.version}";
    hash = "sha256-r/ynx3a0SASxBDgbLIN1KOkphAqorLJnX7eFMI8l4bY=";
  };

  vendorHash = "sha256-3Vs2g4qWKSIyEcLJMoLjBpKUA5TgUWl0D2R8NCzi6is=";

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X github.com/spar/dpad/cmd.version=${final.version}"
  ];

  postInstall = ''
    ln -s dpad "$out/bin/dp"
  '';

  meta = {
    description = "Terminal UI and CLI for Docker and Podman";
    homepage = "https://dpad.sh";
    changelog = "https://github.com/spar/dpad/releases/tag/v${final.version}";
    license = lib.licenses.gpl3Only;
    mainProgram = "dp";
    platforms = lib.platforms.unix ++ lib.platforms.windows;
  };
})
