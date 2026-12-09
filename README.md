# BuildProof

**Verifiable proof-of-creation and version history for digital work, powered by Gno.land.**

BuildProof lets a creator publish a SHA-256 fingerprint of a work to a Gno.land realm. The realm records the transaction's originating wallet address, a human-readable title, a reference URL, the fingerprint, version number, and block height. Later versions append new records instead of overwriting the original.

## Why BuildProof

A file can be copied, renamed, or moved. A cryptographic digest gives it a stable fingerprint: if even one byte changes, its SHA-256 digest changes. Publishing that digest on-chain creates a public, timestamped-by-block-height commitment associated with the signing wallet.

BuildProof is an evidence and provenance tool. It does **not** independently establish legal ownership, prove that the submitter created the work, verify the contents of a URL, or replace copyright registration. A blockchain record proves that a wallet submitted a particular digest and metadata at a particular chain height.

## Current implementation

- Gno realm for registering works.
- SHA-256 digest format validation (64 hexadecimal characters).
- Originating signer captured by the realm; the client cannot choose the creator address.
- Creator-only version append operation.
- Public record lookup and realm rendering.
- Browser UI for local SHA-256 fingerprinting and Adena wallet calls.
- Append-only records: previous versions remain available.

## Repository layout

- `gnomod.toml` — Gno module declaration.
- `realm.gno` — stateful BuildProof realm.
- `realm_test.gno` — realm tests.
- `docs/SECURITY.md` — security model and limitations.
- `docs/DEMO.md` — demo walkthrough.

## Develop locally

Install the official Gno toolchain, then run:

```sh
gno version
gno fmt ./...
gno lint ./...
gno test ./...
gnodev .
```

The Gno.land documentation's [Getting started guide](https://docs.gno.land/builders/getting-started/) explains installation and local development.

## Deploy

Before deploying, replace `your-g1-address` in `gnomod.toml` with the deploying wallet's actual `g1...` address. The realm path and the browser app's configured path must match. The current public testnet is Onyx. Deployment requires a Gno wallet, testnet funds, and a package path under the deploying account's address namespace. See the official [deployment instructions](https://docs.gno.land/builders/getting-started/#deploy-to-a-shared-network).

Do not publish a wallet mnemonic or private key. Do not reuse a wallet holding valuable assets for development.

## Status

This repository contains the initial implementation. It is **not yet compiler-verified or deployed**. Test results, deployment package path, transaction hash, and a live demo URL will be added only after they are independently verified.

## License

License selection is pending.
