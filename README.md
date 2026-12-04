# Nix Packaging for Kubetail

This repository contains Nix packaging for the [`kubetail`](https://github.com/kubetail-org/kubetail) CLI tool. It is meant to be consumed primarily as a flake but the `default.nix` can also be imported directly by non-flakes too.

## Flake

```console
# Try without installing
nix run github:kubetail-org/kubetail-nix

# Open a shell with `kubetail` installed
nix shell github:kubetail-org/kubetail-nix

# Install to your profile
nix profile add github:kubetail-org/kubetail-nix
```

## Non-Flake

```console
# Try without installing
nix-build https://github.com/kubetail-org/kubetail-nix/archive/refs/heads/main.tar.gz

# Open a shell with `kubetail` installed
nix-shell https://github.com/kubetail-org/kubetail-nix/archive/refs/heads/main.tar.gz

# Install to your profile
nix-env -i -f https://github.com/kubetail-org/kubetail-nix/archive/refs/heads/main.tar.gz
```

## Usage

After installation, run:

```console
kubetail --help
```

For more information on using Kubetail, visit the [source repo](https://github.com/kubetail-org/kubetail) or the [official documentation](https://www.kubetail.com/).

## Development

### Flake

Start the `kubetail-nix-dev` container:

```console
docker compose up
```

Start a shell inside the container:

```console
docker exec -it kubetail-nix-dev bash
```

This project will be mounted in the `/kubetail-nix` directory where you can run `nix build .`, etc.

### Non-Flake

Start a shell inside a nix container:

```console
docker run --rm -it -v "$PWD":/kubetail-nix nixos/nix bash
```

This project will be mounted in the `/kubetail-nix` directory where you can run `nix-build .`, etc.

## Releases

`.github/workflows/release.yml` checks hourly for a newer [kubetail](https://github.com/kubetail-org/kubetail) CLI final. It renders `default.nix` from `.github/ci-config/default.nix.tmpl` and the release's vendored source, builds it, and pushes it to `main` as the `kubetail-nix-release` app, tagged `<version>-<n>` with a GitHub release. Dispatch it to release a version by hand. `nix run` and `nix profile add` build `main`.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Support

For issues related to:
- This Nix packaging: Open an issue in this repository
- The kubetail tool itself: Visit the [kubetail repository](https://github.com/kubetail-org/kubetail)
