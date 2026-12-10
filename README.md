# BuildProof

**Verifiable proof-of-creation and version history for digital work, powered by Gno.land.**

BuildProof lets a creator publish a SHA-256 fingerprint of a work to a Gno.land realm. The realm records the transaction's originating wallet address, a human-readable title, a reference URL, the fingerprint, version number, and block height. Later versions append new records instead of overwriting the original.

## Why BuildProof

A file can be copied, renamed, or moved. A cryptographic digest gives it a stable fingerprint: if even one byte changes, its SHA-256 digest changes. Publishing that digest on-chain creates a public commitment associated with the signing wallet and the chain height.

BuildProof is an evidence and provenance tool. It does **not** independently establish legal ownership, prove that the submitter created the work, verify the contents of a URL, or replace copyright registration. A blockchain record proves that a wallet submitted a particular digest and metadata at a particular chain height.

## Current implementation

- Gno realm for registering works.
- SHA-256 digest format validation (64 hexadecimal characters).
- Originating signer captured by the realm; the client cannot choose the creator address.
- Creator-only version append operation.
- Public record lookup and realm rendering.
- Browser UI for local SHA-256 fingerprinting and Adena wallet calls.
- Append-only records: previous versions remain available.
- Onyx testnet deployment is live and publicly queryable.


### Optional GnoConnect handoff

The browser client also exposes an optional GnoConnect transaction-link handoff for the Onyx testnet. It prepares a realm call for `AddWork` or `AddVersion` using the locally calculated digest and the entered metadata. The handoff does not submit a transaction by itself: a compatible GnoConnect wallet/client must interpret the link and obtain the user's explicit signature.

The existing Adena `window.adena` connection and `DoContract` path remain available and unchanged. GnoConnect client availability and Android wallet interoperability are not guaranteed by the BuildProof frontend; if a wallet approval screen does not appear, the request has not been signed or submitted. Never enter a recovery phrase or private key into BuildProof.

## Repository layout

- `gnomod.toml` — Gno module declaration.
- `realm.gno` — stateful BuildProof realm.
- `realm_test.gno` — realm tests.
- `index.html` — browser client.
- `docs/SECURITY.md` — security model and limitations.
- `docs/DEMO.md` — demo walkthrough.

## Create and update commitments

1. Calculate the SHA-256 digest locally from the exact file being committed (for example, `sha256sum README.md`).
2. Call `AddWork` with a title, an HTTPS reference, and the 64-character digest. The realm derives the creator from the transaction signer and creates version 1.
3. When the file changes, calculate its digest again and call `AddVersion` with the work ID, HTTPS reference, and new digest.
4. Only the original creator wallet can append versions. Earlier records remain in the registry.

A digest only identifies the exact bytes hashed. Keep the original file and verify its digest independently when checking a commitment.

## On-chain deployment

- Network: Onyx testnet (`onyx-1`).
- Package: `gno.land/r/g1lmr0mgd750ujcs292m6r0qu2vl9ynru083kl2w/buildproof`.
- Package status: **live**.
- Deployment height: `1751669`.
- Deployment transaction: `zLAeWlvb3l6hYeNN1yp+yRqzaAV1q+fTI4xy9CghVFs=`.
- Public realm: [BuildProof on Gno.land](https://gno.land/r/g1lmr0mgd750ujcs292m6r0qu2vl9ynru083kl2w/buildproof).

The first test commitment (Work ID 1, Version 1) was confirmed at height `1751822`. Its transaction hash is `7BvbdWmlnbeDrL4PeB/g/jDhbIgbSWQbFpFRhrhFXwk=`.

## Develop locally

Install the official Gno toolchain and check out the matching Gno source revision. Set `GNOROOT` to that source tree so the compiler can resolve the Gno standard library.

```sh
gno version
gno fmt -diff .
gno lint .
gno test .
```

To apply formatting after reviewing the proposed changes, run `gno fmt -w .`.

The Gno.land documentation's [Getting started guide](https://docs.gno.land/builders/getting-started/) explains installation and local development.

## Verification status

- Gno toolchain: v1.8.1.
- Local realm tests: passed.
- GitHub Actions formatter, linter, and test workflow: passed.
- Onyx deployment and public realm rendering: verified.
- First on-chain commitment: verified.
- Public hosted frontend and demo recording: still to be completed.
- License selection: pending.

Test results and on-chain transaction details are included above. A hosted frontend and demo URL will be added after they are available.

## Security

Do not publish a wallet mnemonic or private key. Do not reuse a wallet holding valuable assets for development. Use a dedicated testnet wallet.

## License

License selection is pending.
