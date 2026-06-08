# One-time release setup

Source lives in the private repo `sdkfile/tokenrelief`. Its `.github/workflows/release.yml`
builds the binaries and publishes them **here** (public), so `brew`/`scoop`/`curl`
can fetch without auth.

## 1. Create a PAT and add it as a secret on the PRIVATE repo

The workflow needs to create releases and push the generated manifests to this
public tap repo, so it needs a token with write access here.

- Create a token: https://github.com/settings/tokens
  - Classic: scope `repo`, or
  - Fine-grained: Repository access = `sdkfile/homebrew-tap`, Permissions =
    Contents (Read and write).
- Add it to the private source repo as a secret named `TAP_TOKEN`:
  `gh secret set TAP_TOKEN --repo sdkfile/tokenrelief`

## 2. Cut a release

From the private source repo:

```sh
git tag v0.1.0
git push origin v0.1.0
```

The workflow will:
1. Build macOS (arm64/x64), Linux musl (arm64/x64), Windows (x64).
2. Upload the archives + `.sha256` to a `v0.1.0` release on this repo.
3. Generate `Formula/tokenrelief.rb` and `bucket/tokenrelief.json` here.

After it finishes:

```sh
brew install sdkfile/tap/tokenrelief
# or
curl -fsSL https://raw.githubusercontent.com/sdkfile/homebrew-tap/main/install.sh | sh
```

To rebuild a tag without re-tagging, run the workflow manually
(Actions → release → Run workflow → enter the tag).
