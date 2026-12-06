/**
  # gitfold

  FUSE filesystem that exposes every branch and commit of a git repository as a
  folder. Snapshots are read-only; workspaces are editable git worktrees backed
  by the object database.

  ## 🛠️ Tech Stack

  - [gitfold @ GitHub](https://github.com/pkukielka/gitfold).
*/
{
  rustPlatform,
  fetchFromGitHub,
  lib,
  pkg-config,
  fuse3,
  makeWrapper,
  git,
}:
rustPlatform.buildRustPackage (final: {
  pname = "gitfold";
  version = "0.5.3";

  src = fetchFromGitHub {
    owner = "pkukielka";
    repo = "gitfold";
    tag = "v${final.version}";
    hash = "sha256-TDpTqUf7KuHgdOBZH0OcjOl/xjHH6fD59AIISy7+v1k=";
  };

  cargoHash = "sha256-mGT1px0a9kMyfWkeMAgEeRl6Z5RLaD0TL8qoi+LZOxU=";

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  buildInputs = [ fuse3 ];

  nativeCheckInputs = [ git ];

  postInstall = ''
    wrapProgram "$out/bin/gitfold" \
      --prefix PATH : ${lib.makeBinPath [ fuse3 ]}
  '';

  meta = {
    description = "Git revisions as a FUSE filesystem";
    homepage = "https://github.com/pkukielka/gitfold";
    changelog = "https://github.com/pkukielka/gitfold/releases/tag/v${final.src.tag}";
    license = with lib.licenses; [
      asl20
      mit
    ];
    mainProgram = "gitfold";
    platforms = lib.platforms.linux;
  };
})
