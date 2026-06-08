# TokenRelief — install

Prebuilt binaries for [TokenRelief](https://tokenrelief.vercel.app), the CLI that
diagnoses (free) and treats (subscription) AI-coding token waste.

The CLI source is private; this repo hosts the public release binaries and the
Homebrew / Scoop manifests.

## macOS / Linux — Homebrew

```sh
brew install sdkfile/tap/tokenrelief
```

(`brew tap sdkfile/tap` then `brew install tokenrelief` also works. Works on
Linux via Homebrew on Linux.)

## macOS / Linux — curl

```sh
curl -fsSL https://raw.githubusercontent.com/sdkfile/homebrew-tap/main/install.sh | sh
```

Installs to `~/.local/bin` (override with `TOKENRELIEF_BIN_DIR`).

## Windows — Scoop

```powershell
scoop bucket add tokenrelief https://github.com/sdkfile/homebrew-tap
scoop install tokenrelief
```

Or download the `x86_64-pc-windows-msvc.zip` from the
[latest release](https://github.com/sdkfile/homebrew-tap/releases/latest) and put
`tokenrelief.exe` on your `PATH`.

## Verify

```sh
tokenrelief --version
tokenrelief diagnose
```

---

`Formula/tokenrelief.rb` and `bucket/tokenrelief.json` are generated automatically
by the release workflow in the (private) source repo — do not edit by hand.
