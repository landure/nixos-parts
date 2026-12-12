# nixos-parts

Reusable dendritic `flake-parts` NixOS and Home Manager modules.

## Scope

This repository currently exposes:

- `nixosModules.biapy`
- `nixosModules.default`
- `homeModules.biapy`
- `homeModules.default`
- `checks.x86_64-linux.statix`
- `checks.x86_64-linux.nixf-diagnose`
- `checks.x86_64-linux.nil-diagnostics`

The flake also wires in `nix-auto-follow`.

## Use

Inspect outputs:

```sh
nix flake show
```

Format Nix files:

```sh
nix fmt
```

Run checks:

```sh
nix flake check
```

Run a single lint check:

```sh
mise run lint:statix
# or: mise run run-check statix
```

Run all lints (Nix checks + taplo/rumdl):

```sh
mise run lint
```

## Development notes

- `flake.nix` is hand-maintained.
- Formatting is provided by `nixfmt` and `nixfmt-tree`.
- Nix lint checks are exposed as flake checks and run via `mise` tasks.
- Tests are defined as `flake.tests` Nix expressions.

## 🛠️ Tech Stack

- [NixOS](https://nixos.org/).
- [flake-parts homepage](https://flake.parts/)
  ([flake-parts @ GitHub](https://github.com/hercules-ci/flake-parts)).
- [nix-auto-follow @ GitHub](https://github.com/fzakaria/nix-auto-follow).

### ❄️ Dendritic Nix

- [import-tree homepage](https://import-tree.oeiuwq.com/)
  ([import-tree @ GitHub](https://github.com/vic/import-tree)).

### Development tools

- [nixfmt @ GitHub](https://github.com/NixOS/nixfmt).

## 📝 Documentation

- [Dendrix](https://dendrix.oeiuwq.com/index.html).

## 🙇 Acknowledgements

- [Elevate Your Nix Config With Dendritic Pattern @ Vimjoyer's YouTube](https://www.youtube.com/watch?v=-TRbzkw6Hjs).
