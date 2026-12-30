<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Human
-->

# Runbook

## [FACT] Build/release

```powershell
.\build.ps1 -Test
gh attestation verify Browso-Setup.exe --repo Charteredprofessionals/browso
```

## [FACT] Restart worker

No Worker restart command is declared. Redeploy with the repository's Wrangler workflow after confirming secrets and configuration.

## [FACT] Rotate OAuth secret

1. Create replacement Google OAuth client secret.
2. Run `npx wrangler secret put GOOGLE_CLIENT_SECRET`.
3. Verify sign-in and refresh in a real loopback flow.
4. Revoke the old secret only after verification.

## [FACT] Backup/restore profile

- Profile root is identified by `MADIFY_DATA`, Store LocalState, portable `data/`, or `%LOCALAPPDATA%\Madify`.
- Copy the profile folder while Madify is closed.
- Restore only the intended profile; account refresh tokens are DPAPI-bound to the Windows account.

## [UNKNOWN] Operations

Scale workers, backups, disaster recovery, escalation paths, service owners, and on-call contacts are not declared.
