# VPI Going Dark CLI (`vpi-dark`)

**Zero-Disk. Volatile `mlock` RAM. Cryptographically Burned.**

Official command-line client for **[VPI Going Dark](https://dark.vpihive.com)** — a zero-knowledge burn-after-read secret dead-drop and Canary Tripwire engine built in **Rust + Zig + Go** in Aberdeen, Scotland.

- **Live Vault:** [https://dark.vpihive.com](https://dark.vpihive.com)
- **Technical Whitepaper (`VPI-WP-2026-01`):** [https://dark.vpihive.com/architecture](https://dark.vpihive.com/architecture)
- **Bitcoin `.ots` Certificate Showcase:** [https://dark.vpihive.com/certificate](https://dark.vpihive.com/certificate)

## Features

- **Browser-Compatible Client-Side Encryption:** Encrypts secrets locally with `AES-256-GCM` before upload; the decryption key stays strictly inside the URL `#fragment` and is never sent over HTTP.
- **Zero-Disk Volatile `POSIX mlock()` RAM:** Server ciphertext is pinned in non-swappable physical RAM and overwritten with `0x00` on first read (`HTTP 410 Gone` on replay).
- **Bitcoin `.ots` Proof-of-Burn:** Optionally mints a tamper-evident OpenTimestamps receipt on destruction (`--ots`).
- **Canary Tripwires:** Generate pass-prefixed decoy URLs for `.env.backup` files or staging servers that return a silent `404` while firing instant push alerts.

## Quickstart

```bash
git clone https://github.comLiamC-VPI/vpi-dark-cli.git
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

## License

MIT License — VPi Solutions (Aberdeen, Scotland).

> **Licensing Boundary:** The MIT License applies strictly to this open-source `vpi-dark-cli` client utility. The hosted VPI Going Dark server engine (Rust `mlock` + Zig `XChaCha20` + Go), White-Label Partner Studio, and Veritempus attestation infrastructure remain proprietary to VPi Solutions (Aberdeen, Scotland).
