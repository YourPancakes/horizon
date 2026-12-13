# Horizon task-local native dependencies

Source `/workspace/scratch/385da34ebe58/horizon-build-env.sh` to use the exact Rust 1.100.1 toolchain and these native dependencies. The toolchain is installed under `/home/agent/.cargo` and `/home/agent/.rustup`; native libraries and headers are extracted under this directory's `root` subdirectory. No system package-manager state was changed.

The official Debian trixie package index is pinned to `https://snapshot.debian.org/archive/debian/20261211T020000Z/dists/trixie/main/binary-amd64/Packages.xz`. Its 9,679,304 bytes match SHA256 `be3d7d96a040eda0505c1808cccc67f183bbc05dff0842c50f88e6c396557412`, identical to the prior environment. `package-manifest.json` preserves each package's exact version, filename, size, SHA256, and dependency metadata from that index. `restore-native.py` downloads the recorded genuine Debian archives, verifies size and checksum before each extraction, and uses only `dpkg-deb --extract`.

The initial restored closure comprised 38 archives totaling 8,345,340 bytes: seven ALSA/udev/cap packages (1,324,416 bytes), 16 Fontconfig/Freetype packages (4,705,376 bytes), and 15 XKB/XCB packages (2,315,548 bytes). The libcap-dev archive supplies libpsx; this snapshot has no separate libpsx2 package.

`pkg-config` is an explicit module allowlist wrapper around `/usr/bin/pkg-config`. It uses supported `PKG_CONFIG_SYSROOT_DIR` and prefix, exec_prefix, and libdir overrides. It deliberately preserves genuine includedir values, including Freetype and libpng suffix directories. All 62 extracted .pc files remain byte-identical to the hashes recorded in `genuine-pkgconfig-sha256.json`; the original 52 are also unchanged against the preserved initial snapshot. Other pkg-config requests delegate without relocation.

`env.sh` provides task-local PKG_CONFIG_PATH, LIBRARY_PATH, C_INCLUDE_PATH, and LD_LIBRARY_PATH without introducing empty search-path entries. The host supplies glibc 2.41, fontconfig configuration, and XKB data. No compiler flags or Cargo features are set by these environment files.

`resolution-validation.json` contains the exact pkg-config outputs and `ldd -r` output. All 33 module version/dynamic/static queries pass, every returned include/library directory exists, and all 28 checked runtime libraries plus the wayland-scanner executable resolve without missing dependencies or undefined symbols. This establishes dependency resolution only; no application compilation, tests, or benchmarks were run as part of recovery.

## Completed launcher development closure

The authorized extension adds 16 genuine archives totaling 4,594,448 bytes: Wayland development/runtime/scanner packages, libffi, X11/X11-XCB development/runtime/data packages, xtrans development headers, and Vulkan development/runtime packages. The complete closure is now 54 archives totaling 12,939,788 bytes. Each extension archive is separately listed with its exact version, size, filename, and SHA256 in `launcher-extension-manifest.json`; `package-manifest.json` contains all 54.

The original recovery manifests and checks are retained in `initial-*` files. The module allowlist now also includes wayland-client, wayland-cursor, wayland-egl, wayland-server, wayland-scanner, libffi, x11, x11-xcb, xtrans, and vulkan. Genuine metadata remains unchanged. The wayland-scanner metadata resolves to the extracted executable, and its loader dependencies resolve against the supplied libraries plus genuine host libxml2/glibc dependencies.

To repeat metadata/loader checks without compiling, source `env.sh` and run `python3 validate-native.py`. The full results are in `resolution-validation.json` and the concise output is in `validation.log`. No Rust builds, tests, benchmarks, system installations, or repository edits were performed during this extension.
