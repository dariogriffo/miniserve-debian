![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/miniserve-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/miniserve-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/miniserve-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/miniserve-debian)

<h1>
   <p align="center">
     <a href="https://github.com/svenstaro/miniserve"><img src="https://github.com/dariogriffo/miniserve-debian/blob/main/miniserve-logo.svg" alt="miniserve Logo" width="128" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/miniserve-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>miniserve for Debian
   </p>
</h1>
<p align="center">
 For when you really just want to serve some files over HTTP right now!
</p>

# miniserve for Debian

This repository contains build scripts to produce the _unofficial_ Debian and
Ubuntu packages (.deb) for [miniserve](https://github.com/svenstaro/miniserve/)
hosted at [deb.griffo.io](https://deb.griffo.io)

The package is called `miniserve`, with the same name and file layout as the
`miniserve` package in the official Debian (forky, sid) and Ubuntu (26.10 and
later) archives. This package carries the latest upstream release, so it
replaces the archive's `miniserve` on a normal `apt upgrade`. It installs:

- `/usr/bin/miniserve`, upstream's own release binary, unchanged
- the `miniserve(1)` man page and bash, zsh and fish completions, generated
  by the binary itself (`--print-manpage`, `--print-completions`)
- upstream's hardened systemd template unit,
  `/usr/lib/systemd/system/miniserve@.service`. As in the archive package,
  **nothing is enabled or started on install**. To serve `/srv/www` as a
  service (reachable from localhost only, see the unit's `IPAddressAllow=`;
  escape other paths with `systemd-escape`, keeping the leading `-`):

```sh
sudo systemctl enable --now miniserve@-srv-www
```

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures (all distributions):
- amd64 (x86_64)
- arm64 (aarch64)
- armhf (32-bit ARM)
- riscv64

Upstream only publishes Linux builds for these four architectures, so there
are no i386, armel, ppc64el or s390x packages. The amd64, arm64 and armhf
binaries are statically linked; the riscv64 one needs glibc 2.27 or later,
older than every supported suite.

One package per architecture is built and shared by every suite
(`miniserve_<version>-<build>~griffo_<arch>.deb`).

### Versioning

Debian forky and sid already ship miniserve 0.35.0 as `0.35.0-8` (Ubuntu
26.10: `0.35.0-4`). A `0.35.0-1~griffo` would sort below both, so the first
release of 0.35.0 here is build 9 (`0.35.0-9~griffo`, release `0.35.0+9`).
New upstream versions start again at build 1, which sorts above any older
archive version.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the miniserve source code, see
[miniserve](https://github.com/svenstaro/miniserve/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-miniserve-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-miniserve-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/miniserve-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y miniserve
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/miniserve-debian/releases) page.
2. Install it with apt, so the dependencies are pulled in.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <miniserve_version> <build_version> <architecture>
# Example: ./build.sh 0.35.0 9 arm64
```

### Build for all architectures
```sh
./build.sh <miniserve_version> <build_version> all
# Example: ./build.sh 0.35.0 9 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64, armhf, riscv64)

## Disclaimer

- This repo is not open for issues related to miniserve. This repo is only for _unofficial_ Debian packaging.
