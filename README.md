# LyricaTV

An experimental, Apple Music-inspired synchronized-lyrics experience for Spotify on Apple TV.

> **Development status:** early proof of concept. This repository does not yet contain a working Spotify modification or a distributable IPA. The player bridge is diagnostic-only and has not been compiled or runtime-validated on an Apple TV.

## Vision

- Full-screen lyrics over blurred album artwork with dynamic colour treatment.
- Timed karaoke-style line and word highlighting.
- Translation and romanization when available.
- Smooth transitions and Siri Remote-friendly navigation.

## Compatibility research target

| Item | Target |
|---|---|
| Device | Apple TV 4K (3rd generation) |
| tvOS | 26.0 |
| Spotify bundle ID | `com.spotify.client` |
| Analysed Spotify version | 9.1.42 (build 914202062) |
| IPA minimum OS | tvOS 17.0 |
| Recorded build SDK | tvOS 26.1 |
| Development host | Windows; native tvOS builds require macOS + Xcode, locally or through CI |

These are research targets, not a claim of verified compatibility.

## Repository layout

- `prototype/` — browser-based visual prototype; no Spotify integration.
- `fixtures/` — sample timed lyrics.
- `lyrics/` — standalone LRC parser.
- `tests/` — parser tests and test notes.
- `tweak/` — diagnostic player-state bridge experiment.
- `research/` — IPA inspection findings and compatibility notes.

The original ad-blocking dylib is intentionally **not included**. It must remain untouched in the user's existing Spotify installation and should not be redistributed from this repository.

## Current status

| Component | Status |
|---|---|
| Visual prototype | Present; standalone browser prototype |
| LRC parser | Implemented; basic reference tests pass |
| Spotify player bridge | Diagnostic code drafted; build/runtime validation pending |
| Lyrics response adapter | Not implemented |
| Native tvOS lyrics UI | Not implemented |
| Theos packaging | Not implemented |
| GitHub Actions IPA build | Not implemented |
| Apple TV device testing | Not performed |

## Run the prototype

Open `prototype/index.html` in a modern browser. It is a visual/interaction prototype and does not connect to Spotify.

## Run tests

Install pytest with `python -m pip install pytest`, then run `python -m pytest -q`.

## Development principles

1. Preserve the user's existing Spotify installation.
2. Keep lyrics functionality isolated from existing ad-block functionality.
3. Do not replace or reorder existing hooks without compatibility tests.
4. Keep playback observation read-only.
5. Never log Spotify authorization headers, tokens, or private account data.
6. Build and test against a clean copy of the IPA; do not silently overwrite an installed app.
7. If the experimental lyrics module fails to initialize, Spotify should continue launching normally.

## Research notes

Start with [Spotify 9.1.42 inspection](research/spotify-9.1.42.md), [runtime findings](research/9.1.42-runtime-findings.md), and [tweak survey](research/tweak-survey.md).

## Legal

LyricaTV is an independent, unofficial project and is not affiliated with, endorsed by, or sponsored by Spotify or Apple. Spotify, Apple, and related marks are the property of their respective owners. Lyrics may be copyrighted; this repository does not bundle commercial lyrics catalogues.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development and issue-reporting guidance.
