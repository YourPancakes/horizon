# Recovered Rust toolchain

Source `env.sh` from this directory, or source `/workspace/scratch/385da34ebe58/horizon-build-env.sh` for both Rust and native dependencies.

The task uses the original user-local `/home/agent/.cargo` and `/home/agent/.rustup` locations. `CARGO_HOME`, `RUSTUP_HOME`, and `RUSTUP_TOOLCHAIN=1.100.1` are explicit; no system files or repository configuration were changed.

The rustup bootstrap came from `https://static.rust-lang.org/rustup/dist/x86_64-unknown-linux-gnu/rustup-init`. Its SHA256 was verified against the adjacent official `.sha256` download before executing: `b1c8cb14e30889e7e2999e6b69e62d9e9b9ffc0f4df8180564d306d9680e6c55`. Exact bootstrap URL, size, checksum, installation homes, and toolchain pin are in `bootstrap-provenance.json`.

Installation used the downloaded bootstrap with `-y --profile minimal --default-toolchain 1.100.1 --no-modify-path`, with the explicit CARGO_HOME and RUSTUP_HOME values above. Components were then added with `/home/agent/.cargo/bin/rustup component add --toolchain 1.100.1 rustfmt clippy`, under the same homes. Rustup performs the official component archive verification. Logs are `install.log` and `components.log`.

`installed-toolchain.json` preserves full version output: rustc 1.100.1 (20ddd0171 2026-11-25), Cargo 1.100.1 (3acc79c0c 2026-11-05), rustfmt 1.11.0-stable, and Clippy 0.1.100. LLVM is 23.1.5; host is x86_64-unknown-linux-gnu. Installed components are cargo, clippy, rust-std, rustc, and rustfmt.

`cargo fetch --locked` completed successfully in `/workspace/scratch/385da34ebe58/horizon`; the exact result and download log are saved beside this file. This only populated the dependency cache. No build, test, or benchmark workloads were run during recovery.
