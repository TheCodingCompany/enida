# Security policy

## Reporting a vulnerability

Please do **not** open a public issue for a security problem in ENIDA.

Report it privately through GitHub: open the **Security** tab of this repository and choose
**Report a vulnerability**. Include the version (`nad version`), the platform, and the steps to
reproduce. We confirm receipt within three working days and keep you informed until it is fixed.

## Verifying a release

Every release has three independent proofs. Check at least one before you run anything.

1. **PGP signature of the checksums.** `SHA256SUMS.txt.asc` is signed with the ENIDA release key in
   [ENIDA-release-key.asc](ENIDA-release-key.asc), fingerprint
   `34FA DA5D 5AB0 2ED7 A640  339C 0B7E 0A00 5066 99C5`:

       gpg --import ENIDA-release-key.asc
       gpg --verify SHA256SUMS.txt.asc SHA256SUMS.txt
       sha256sum --ignore-missing -c SHA256SUMS.txt

2. **Build provenance from GitHub.** Every file has an attestation that it was published by the
   release workflow of this repository:

       gh attestation verify <file> --repo TheCodingCompany/enida

3. **Code signatures.** Linux packages carry a signed manifest (`release.json`) that the installer
   and `nad-update` check against the release keys built into ENIDA. Windows installers and
   executables will be signed with Authenticode by the publisher (Properties → Digital Signatures);
   releases marked *early access* may not be yet, as their notes say.
