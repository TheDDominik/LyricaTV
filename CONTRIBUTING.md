# Contributing

Thanks for your interest in LyricaTV. The project is experimental and compatibility-sensitive.

## Before opening an issue

Include, where relevant:

- Apple TV model and tvOS version.
- Spotify app version and build number.
- Whether the issue occurs in the unmodified app or only in an experimental build.
- Relevant logs with tokens, account identifiers, and personal data removed.
- Exact reproduction steps and expected versus actual behaviour.

Do not upload IPA files, signing certificates, provisioning profiles, access tokens, or private account data to public issues.

## Development principles

- Keep the lyrics subsystem separate from existing Spotify modifications.
- Preserve original playback and ad-block behaviour.
- Prefer read-only observation and documented interfaces.
- Use defensive runtime checks; undocumented selectors can change between Spotify releases.
- Never log authorization headers, cookies, tokens, or raw private responses.
- Add tests for parsers and timing logic.
- Clearly label static-analysis hypotheses as unverified until tested on-device.

## Pull requests

- Explain the motivation and compatibility impact.
- Include test results and the exact Spotify/tvOS versions tested.
- Keep changes focused and avoid bundling copyrighted lyrics or proprietary binaries.
- Do not claim device compatibility without an actual device test.
