# ITR Homebrew tap

Install or upgrade the v0.4.0 RC1 source-pinned formula:

```sh
brew install hritik-vashishth/itr/itr
brew update && brew upgrade itr
brew test itr
```

Existing local and private GitHub relay commands remain supported. macOS users can opt in to persistent request-driven snapshots:

```sh
itr watch install --repo OWNER/PRIVATE_REPO --issue 1 --consent
itr watch capture -- COMMAND ARGS
```

Requires authenticated GitHub CLI for remote operations. No service starts automatically at package installation. Captures are explicitly designated bounded command output, not arbitrary historical terminal output. Stop an existing packaged listener before upgrading and reinstall after upgrading; source-installed listeners remain separate.

[ITR source and README](https://github.com/Hritik-Vashishth/ITR) · [Request relay guide](https://github.com/Hritik-Vashishth/ITR/blob/main/docs/request-relay.md) · [v0.4 RC1 qualification](https://github.com/Hritik-Vashishth/ITR/blob/main/docs/release-v0.4.0-rc1.md)

The source-installed listener passed two live Mac request-response cycles with independently checked digests. Homebrew installation and packaged LaunchAgent verification for v0.4 remain pending.
