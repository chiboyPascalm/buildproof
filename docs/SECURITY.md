# Security model

## What the realm guarantees

- The creator field is obtained from Gno's original transaction signer context, not from a user-supplied address.
- A SHA-256 digest must be exactly 64 hexadecimal characters.
- A new work begins at version 1.
- Only the original creator address can append later versions.
- Version records are appended; the contract exposes no edit or delete operation.
- The reference URL must begin with `https://`.

## What it does not guarantee

- The realm does not download or inspect the referenced file.
- The realm does not compute SHA-256 on-chain. The client must hash the exact file bytes before submission.
- The realm cannot prove that the signer authored the work or had rights to submit it.
- A URL may later change or become unavailable.
- A digest is not a substitute for a signed original file, trusted timestamping procedure, or legal registration.

## Client requirements

A production client should hash the exact original bytes with SHA-256, display the digest before wallet confirmation, and let the user verify the same digest independently. It should never upload private work unless the user explicitly chooses to do so. Wallet signing must be performed by a user-controlled wallet.

## Review before production

The initial realm must pass the pinned Gno compiler, formatter, linter, and test runner. Review signer-context behavior and storage-growth costs against the current Gno security guide before any mainnet deployment.
