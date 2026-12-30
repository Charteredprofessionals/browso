<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Config
-->

# Deployment

## [FACT] CI/CD

`.github/workflows/build.yml` runs on pushes to `build/**` test branches, tag pushes matching `v*`, or manual dispatch:
1. Checkout.
2. Install Rust stable.
3. Generate the app icon assets with `assets/make-icon.ps1`.
4. Run `build.ps1 -Test`.
5. Generate GitHub build attestations for installer, portable ZIP, and executable.
6. Upload artifacts named `browso`.

## [FACT] Promotion

The repository has no explicit staging environment or promotion gates. Test branches under `build/` upload workflow artifacts without creating a GitHub Release. Tagging `v*` starts a tagged build; publishing remains a separate action.

## [FACT] Artifacts

- `Madify.exe`
- `Browso-Setup.exe` — branded direct download.
- `Madify-Setup.exe`
- `Madify-Portable.zip`

## [INFERRED] Browso v1 compatibility

- The first Browso-branded package is planned as version `1.3.0`, preserving monotonic upgrades from Madify `1.2.3`.
- The identical `Madify-Setup.exe` alias remains because existing updaters require that asset name. The installed browser executable and profile paths remain Madify-named; the setup executable's product metadata and direct-download filename use Browso.
- Do not publish until the Windows build, installer upgrade, notification registration, and SHA-256 update flow pass.

## [FACT] Database migrations

No database migration framework is used. JSON compatibility is handled in `store::load/save` and `serde(default)`.

## [FACT] Rollback

- Keep the previous installer/portable ZIP.
- Reinstall or replace the executable with the prior signed/attested artifact.
- Do not remove profile data unless rollback is intentionally destructive.

## [UNKNOWN] Release hosting

Environment promotion, infrastructure owners, release signing policy, and Cloudflare deployment automation are not documented.
