# BuildProof demo walkthrough

## Live deployment

- Network: Onyx testnet (`onyx-1`).
- Realm: `gno.land/r/g1lmr0mgd750ujcs292m6r0qu2vl9ynru083kl2w/buildproof`.
- Public realm: https://gno.land/r/g1lmr0mgd750ujcs292m6r0qu2vl9ynru083kl2w/buildproof
- Deployment height: `1751669`.
- Creator wallet: `g1lmr0mgd750ujcs292m6r0qu2vl9ynru083kl2w`.

The live registry currently contains two confirmed records for Work ID 1:

| Version | SHA-256 | Onyx block |
|---:|---|---:|
| 1 | `8a1c9432ea321e6c8ae1e3ac7e77e502a86af9f5a29d823d8ca35dc52fc1b2a0` | `1751822` |
| 2 | `4306a6eec442f38e78eae728847b1920e328db5a8fd5e13633b176f36f241e5e` | `1752001` |

Version 2 records the updated repository README. Its transaction hash is:

`A2ynuXJxE3XBbLLRKZ3v0IbpbfuAUwTqlDzvq8aATwk=`

## Browser demonstration

1. Open the hosted BuildProof browser client (once the public frontend deployment is enabled), or serve `index.html` locally over HTTP.
2. Select a local file. The browser computes SHA-256 from its exact bytes; the file itself is not uploaded.
3. Enter a short title and an HTTPS reference to the work.
4. Connect Adena and confirm that it is on Onyx testnet (`onyx-1`).
5. Submit the first commitment and approve the transaction in the wallet.
6. Open the public realm and locate the new record.
7. Modify the file, compute its new SHA-256 digest, and append a version using the original Work ID.
8. Show that both the original and later digests remain visible in the public realm.

## Suggested recording sequence

1. Introduce BuildProof and explain that it records wallet-signed SHA-256 commitments, not legal ownership.
2. Show the browser hashing a selected local file without uploading it.
3. Show the wallet connection and Onyx network confirmation.
4. Show a real transaction confirmation (hide all secrets and unrelated wallet information).
5. Open the public realm and point out Work ID, version, creator, digest, and block height.
6. Show the two existing versions as evidence that updates append rather than overwrite.

Never show a mnemonic, private key, password, or recovery material in the recording.

## Current delivery status

- Gno realm deployed and live on Onyx.
- Two on-chain commitments for Work ID 1 publicly verified.
- Browser client included in `index.html`.
- Public hosted frontend still needs deployment.
- Demo recording still needs to be produced.
- License selection remains pending.
