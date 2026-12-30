# Related tweak/source survey

## Vitrine (pathetic/vitrine; GPL-3.0 fork lineage)

Useful concepts found in source:
- Shared lyrics model (`SGKaraokeLine`, `SGKaraokeWord`).
- Reads Spotify's `color-lyrics` response and keeps lyric lines per track.
- Uses Spotify player state as the playback clock.
- Estimates word-level karaoke timing within line timestamps when exact word timings are absent.
- Supports multiple lyric sources, translations, romanization, line ordering and timing delay.
- Its own engineering guide stresses inspecting view trees and proving every class/selector against the exact binary before hooking.

Compatibility warning: this is an iOS Theos/Logos tweak, not a tvOS 9.1.42 drop-in. The code is a design/reference source, not a binary dependency.

## SpotifyATVAdBlock (schultzyyy271/SpotifyATVAdBlock)

The published source describes five layers: network response interception, bootstrap response rewriting, metadata ad classification, player ad flags and video-ad classification. The current IPA already contains this tweak. Preserve it as-is.

## NowLyrics (Havoc package)

A useful design reference for synchronized lyrics in system media surfaces (Lock Screen, Control Center, Dynamic Island and CarPlay). It is not a tvOS Spotify full-screen lyrics implementation and requires a jailbreak on iOS, so it is not a direct dependency.

## Decision

Reuse Vitrine's lyrics data model/timing concepts after checking its license and adapting to tvOS. Do not copy iOS view code or install another tweak wholesale. Keep LyricaTV's Spotify adapter separate from the ad-block implementation.
