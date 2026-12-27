# Zerodha Kite CLI — browser-based Codespaces setup

This repository provides a **GitHub Codespaces environment** for running the
[official Zerodha Kite CLI](https://github.com/zerodha/kite-cli) in your browser.
You do not need to install Rust or the Kite CLI on your personal computer.

The upstream project is cloned into the Codespace at setup time; its source is
not copied or modified in this repository.

## Start it in your browser

1. Open this repository on GitHub.
2. Select **Code → Codespaces → Create codespace on
   `codespaces-original-kite-cli`**.
3. Wait for the first setup to finish. It installs the upstream Rust toolchain,
   fetches the official source (including its test-data submodule), and builds it.
4. In the Codespaces terminal, run:

   ```sh
   cd kite-cli
   cargo run
   ```

The full-screen terminal interface runs in the browser's integrated terminal.
If you prefer the shell login flow, run `cargo run -- auth login`.

## What is included

- A Rust-enabled Dev Container configuration.
- Automatic checkout of the official `zerodha/kite-cli` repository.
- Automatic dependency fetch and initial build.
- The upstream CLI's own terminal interface and keyboard shortcuts.

For upstream usage, key bindings, features, and troubleshooting, see the
[official Kite CLI README](https://github.com/zerodha/kite-cli#readme) and
[terminal UI guide](https://github.com/zerodha/kite-cli/blob/main/docs/guide/tui.md).

## Credentials and trading safety

- Sign in only through the official CLI login flow.
- Never paste Kite passwords, TOTP seeds, API secrets, or access tokens into
  this repository, source files, chat, or a commit.
- Codespaces stores its workspace on GitHub-hosted infrastructure. Use a
  private Codespace, enable device/account security, and stop or delete the
  Codespace when you are finished.
- This setup runs the real upstream trading client. Orders submitted after
  authentication can affect your real account. Start by exploring read-only
  commands and verify every order carefully.

## Updating the upstream CLI

The initial setup uses the latest upstream `main` at the time the Codespace is
created. To refresh the checkout later:

```sh
cd kite-cli
git pull --ff-only
git submodule update --init --recursive
cargo build
```

## License

The setup files in this repository are MIT-licensed. The upstream Kite CLI is
also MIT-licensed; see its [license](https://github.com/zerodha/kite-cli/blob/main/LICENSE).
