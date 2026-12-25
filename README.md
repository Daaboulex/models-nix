# Models CLI (Nix)

Nix flake packaging for [Models](https://github.com/reyamira/models), a TUI
and CLI for browsing AI models, benchmarks, and coding agents. The flake builds
Models from source and offers it as a package and as an overlay.

Upstream ships its own flake, `nix run github:reyamira/models`, built with
crane and a Rust overlay and served from upstream's binary cache. This one
builds the same release with the nixpkgs you pass in and its Rust, asks you to
trust no cache, and adds the overlay.

It is declared for `x86_64-linux` and `aarch64-linux`. The flake's own check
runs `models --version` and nothing more, so the interface and the subcommands
are not tested here.

## Install

Add the flake:

```nix
{
  inputs.models = {
    url = "github:Daaboulex/models-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}
```

Then add the overlay and install the package. The overlay names the package
`models-cli`. The program it installs is `models`.

```nix
{
  nixpkgs.overlays = [ inputs.models.overlays.default ];
  environment.systemPackages = [ pkgs.models-cli ];
}
```

To run it once without installing:

```bash
nix run github:Daaboulex/models-nix
```

## Use

```bash
models
models --help
```

`models` opens the interface and `models --help` lists the commands. What the
tabs, the keys and the commands do is upstream's to say:
[reyamira/models](https://github.com/reyamira/models#features).

## More

- [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md): building from a clone, the
  check, how new upstream releases and the lock file are picked up

## License

This packaging flake is [MIT](./LICENSE) licensed. Upstream
[Models](https://github.com/reyamira/models) is MIT, see its
[LICENSE](https://github.com/reyamira/models/blob/main/LICENSE).
