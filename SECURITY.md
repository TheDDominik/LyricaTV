# Security policy

LyricaTV is an early-stage research project.

## Reporting

Please do not publish secrets or exploitable details in public issues. For a security-sensitive report, contact the repository owner privately through GitHub.

## Sensitive data

Never commit or post:

- Spotify access or refresh tokens, cookies, or authorization headers.
- Apple signing certificates, private keys, or provisioning profiles.
- Personal account information or private playback data.
- Unmodified proprietary app binaries or third-party tweak binaries.

Logs shared for debugging must be reviewed and redacted first.

## Scope

The project should observe playback state without changing playback or weakening Spotify's existing security controls. Experimental failures should not prevent Spotify from launching.
