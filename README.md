# Homebrew tap for salty-max projects

Homebrew formulae for projects under [github.com/salty-max](https://github.com/salty-max).

## Install

```bash
brew install salty-max/tap/gero
```

Homebrew will auto-tap on first install. To re-pull formulae:

```bash
brew update
```

## Available formulae

| Formula | Project | Description |
|---------|---------|-------------|
| `gero` | [salty-max/gero](https://github.com/salty-max/gero) | 16-bit virtual machine, assembler, disassembler, and Lua-style language compiler — all in pure Zig |

## Platforms

Each formula ships pre-built binaries for:

- `aarch64-darwin` — Apple Silicon macOS
- `x86_64-darwin` — Intel macOS
- `x86_64-linux` — Linux on Intel / AMD

Other targets (Windows, `wasm32-wasi`) are released in the upstream
project but not currently distributed here — file an issue if you
need one.

## License

[MIT](./LICENSE)
