# AGENTS.md — ct

Agent7: read Agents7.md first.

## What it is

**ct** is a Rust desktop text editor with built-in AES-128-GCM encryption. It derives the AES key from the password with PBKDF2-HMAC-SHA256 and a random salt, producing a hex-encoded string in the format `v2/pbkdf2-sha256/iterations/salt/nonce/ciphertext/mac`. The old `nonce/ciphertext/mac` format is still read. Two variants exist:

- **ct** — GUI app (eframe/egui) with file dialogs, clipboard, search, i18n
- **ct_nox** — CLI/headless version, same crypto, usable from other programs

## Stack

- **Language**: Rust (edition 2024, rust-version 1.94.1)
- **GUI**: eframe 0.26.2 (egui)
- **Crypto**: `aes-gcm` crate (AES-128-GCM)
- **CLI**: `clap` (arg parsing in ct_nox) — subcommands: `encrypt`, `decrypt`, `image-encode`, `image-decode`, `image-encode-selected`, `encrypt-folder`
- **i18n**: `i18n-embed` + `i18n-embed-fl` (Fluent system), 95 languages
- **Config**: TOML (`~/.ct/config.toml`), `serde` + `toml` crates
- **Clipboard**: `cli-clipboard`
- **File dialogs**: `rfd` (native file dialogs)
- **Image**: `png` crate (binary frame encode/decode)
- **License**: GPL-3.0
- **Git**: `ssh://git@codeberg.org/veto/ct` (+ GitHub releases)

## Structure

```
ct/
├── src/                 # GUI app (main crate)
│   ├── main.rs          # eframe entry, CT struct, UI layout
│   ├── lib.rs           # re-exports config, icon
│   ├── config.rs        # ~/.ct/config.toml read/write (AppConfig { language, last_dir, toolbar })
│   ├── icon.rs          # hardcoded 64x64 RGBA icon
│   └── assets/fonts/    # 19 .ttf/.otf fonts for international scripts
├── ct_nox/              # CLI subcrate
│   ├── Cargo.toml
│   ├── src/
│   │   ├── main.rs      # clap CLI, encrypt/decrypt by args
│   │   ├── lib.rs       # re-exports modules + PBKDF2/random helpers + legacy key
│   │   ├── ct_nox.rs    # read_file(), write_file()
│   │   ├── encrypt.rs   # encrypt(text, password) -> v2/pbkdf2-sha256/...
│   │   ├── decrypt.rs   # decrypt(ciphertext, password) -> plaintext
│   │   └── image_strip.rs # encode text→PNG frame, decode PNG frame→text
│   ├── run.sh, add.sh, remove.sh, revert.sh
│   └── ct_nox           # prebuilt binary
├── i18n/                # 95 Fluent .ftl locale dirs (e.g. en-US/ct.ftl)
├── pages/public/        # favicon, images, website (index.html)
├── make_deb/            # Debian packaging (src/debian, symlinks to the crate)
├── test/                # experiments: hello_world, rust, java, kotlin, filedialog
├── en-US.ftl            # root Fluent file (used by i18n-embed at build)
├── i18n.toml            # i18n config: fallback_language = "en-US"
├── Cargo.toml           # workspace root, members = ["ct_nox"]
├── run.sh               # cargo watch dev runner
├── ftl_maker            # binary tool for .ftl files
└── rustfmt.toml
```

## Crypto details

- **Algorithm**: AES-128-GCM (AEAD)
- **KDF**: PBKDF2-HMAC-SHA256, 600000 iterations, UTF-8 password, 16-byte random salt
- **Key**: 16 bytes derived from password and salt
- **Nonce/IV**: 12 random bytes
- **MAC**: 16 bytes (authentication tag)
- **Output format**: `v2/pbkdf2-sha256/{iterations}/{hex_salt}/{hex_nonce}/{hex_ciphertext}/{hex_mac}`
- **Legacy**: reads `{hex_nonce}/{hex_ciphertext}/{hex_mac}` (raw padded/truncated password) but never writes it
- **Note**: decryption returns original text on failure (no error shown to user)
- **Maintained implementations**: `ct_nox` (Rust) and `test/java/Gcm` (Java); `test/hello` and `test/rust` are historical experiments

## Image Strip (binary frame)

Encodes encrypted text as a binary frame around a PNG image that starts at 256x256 and grows in 16-pixel steps until the ciphertext fits. Each character = 8 pixels (1px dots), black = 1, white = 0. Bits go clockwise from top-left. ct64.png logo centered in the middle.

**CLI usage:**
```bash
# Encrypt text → image
ct_nox image-encode -t "secret" -p "password" -o out.png

# Encrypt file → image
ct_nox image-encode -f secret.txt -p "password" -o out.png

# Decode image → decrypted text
ct_nox image-decode -f out.png -p "password"
```

**GUI**: "Export as Image" and "Import from Image" buttons in toolbar + File menu.

**Format**: `v2/pbkdf2-sha256/{iterations}/{hex_salt}/{hex_nonce}/{hex_ciphertext}/{hex_mac}` encoded as black/white pixels around the image perimeter.

## Config

Stored at `~/.ct/config.toml`:
```toml
language = "en-US"
last_dir = ""
toolbar = ["open", "save", "search", "close"]
show_recent_files = false
recent_files = []
remember_password = false
saved_password = ""
```
Created automatically on first run. Defaults to system locale if available in i18n/, else `en-US`. `toolbar` lists the buttons shown in the button row; edit it in **Settings → Toolbar**. `show_recent_files` enables the File menu recent-files list; `recent_files` stores the last opened/saved CT paths (max 10). `remember_password` optionally restores/saves the password in config. Missing fields fall back to defaults.

## Build & Run

```bash
# Linux deps
sudo apt-get install -y libclang-dev libgtk-3-dev libxcb-render0-dev libxcb-shape0-dev libxcb-xfixes0-dev libxkbcommon-dev libssl-dev

# Dev (hot-reload)
./run.sh  # cargo watch -w src/ -w ct_nox/src -x run

# Release build (Linux)
cargo build --release

# Debian package (needs debhelper, fakeroot, GTK/X11 dev libs)
cd make_deb/src && dpkg-buildpackage -us -uc -b

# Cross-compile Windows
rustup target add x86_64-pc-windows-gnu
sudo apt install mingw-w64
cargo build --target x86_64-pc-windows-gnu --release

# Cross-compile Mac (needs osxcross)
PATH="$(pwd)/osxcross/target/bin:$PATH" cargo build --target x86_64-apple-darwin
```

## CI

`.github/workflows/`:

- `control.yml` — manual dispatcher (`Build Control`): choose a target, calls the others as reusable workflows (`workflow_call`).
- `linux.yml` — the only workflow with a `push` trigger (`main` / tags); also callable.
- `debian.yml` — builds `make_deb/src` with `dpkg-buildpackage` and releases `make_deb/ct_0.1.0-1_amd64.deb`.
- `macos.yml`, `windows.yml`, `msix.yml`, `freebsd.yml` — manual / controller only.
- In the controller, `msix` runs after `windows` (`needs`), so it packages the freshly built `ct.exe`.

## Conventions

- **No comments in code unless asked.**
- Workspace-wide rules in `~/webs/Agents/AGENTS.md`.
- Verification: `cargo check && cargo build` (run on target host — no cargo in dev container).
- `ct_nox` is a library crate consumed by both the GUI app and its own CLI binary.
- In the GUI, KDF/crypto runs on a worker thread via `start_job`/`poll_job` (egui is immediate-mode; PBKDF2 600k iterations would otherwise freeze the window). The status bar shows a spinner with `Encrypting…`/`Decrypting…` while busy; `JobDone` carries the outcome (set text / status message).
- i18n keys are defined in `en-US.ftl` (root) and mirrored under `i18n/{locale}/ct.ftl`.
