# VPI Going Dark CLI (`vpi-dark`)

[![Release](https://shields.ioLiamC-VPI/vpi-dark-cli?color=f59e0b&label=release)](https://github.com/LiamC-VPI/vpi-dark-cli/releases)
[![CLI Smoke Check](https://github.com/LiamC-VPI/vpi-dark-cli/actions/workflows/ci.yml/badge.svg)](https://github.com/LiamC-VPI/vpi-dark-cli/actions/workflows/ci.yml)
[![License: MIT](https://shields.io)](LICENSE)
[![Zero-Disk RAM](https://shields.io)](https://dark.vpihive.com/architecture)

**Zero-Disk. Volatile `mlock` RAM. Cryptographically Burned.**

Official command-line client for **[VPI Going Dark](https://dark.vpihive.com)** — a zero-knowledge burn-after-read secret dead-drop and Canary Tripwire engine built in **Rust + Zig + Go** in Aberdeen, Scotland.

- **Live Vault:** [https://dark.vpihive.com](https://dark.vpihive.com)
- **Technical Whitepaper (`VPI-WP-2026-01`):** [https://dark.vpihive.com/architecture](https://dark.vpihive.com/architecture)
- **Bitcoin `.ots` Certificate Showcase:** [https://dark.vpihive.com/certificate](https://dark.vpihive.com/certificate)

## Zero-Knowledge Architecture

```text
[Terminal: vpi-dark seal] -- AES-256-GCM (local) --> Key stays in URL #fragment
          |
          v  TLS 1.3 (Ciphertext Only)
[Go Ingress (:8200)] --> [Zig XChaCha20Poly1305] --> [Rust POSIX mlock() RAM]
          |
          v  On First Read
[0x00 Volatile Scrub] --> [Bitcoin OpenTimestamps .ots Proof-of-Burn]
```

## Quickstart

```bash
pip install "vpi-dark-cli[crypto] @ git+https://github.com/LiamC-VPI/vpi-dark-cli.git"
```

Or clone directly:

```bash
git clone https://github.com/LiamC-VPI/vpi-dark-cli.git
cd vpi-dark-cli
./install.sh
```

### Seal a `.env` File From Your Terminal

```bash
vpi-dark seal --file .env --ttl 600
```

### Generate a Canary Tripwire Decoy File (Pro / Lifetime / Partner Pass)

```bash
export VPI_API_KEY="VPI-PASS-XXXXXXXX"
vpi-dark canary prod-db-trap --write-decoy .env.backup
```

### Check Live Zero-Disk Telemetry

```bash
vpi-dark stats
```

## Licensing Boundary

> The MIT License applies strictly to this open-source `vpi-dark-cli` client utility. The hosted VPI Going Dark server engine (Rust `mlock` + Zig `XChaCha20` + Go), White-Label Partner Studio, and Veritempus attestation infrastructure remain proprietary to VPi Solutions (Aberdeen, Scotland).
