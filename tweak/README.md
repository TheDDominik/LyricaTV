# Tweak integration notes

`PlayerBridge.x` is the first native integration unit. It is intentionally diagnostic-only and must be compiled as part of a separate `LyricaTV.dylib` for an isolated test IPA.

- Do not replace `SpotifyATVAdBlock.dylib`.
- Do not change ad-block source, load order, or ad-block settings.
- Do not hook network delegates until method encodings and hook chaining are verified on the target.
- The current starter project is not yet a complete Theos package; it requires a tvOS Theos SDK/toolchain and a macOS build/signing environment.
