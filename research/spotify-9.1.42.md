# Spotify 9.1.42 static inspection

Source IPA: `SpotifyATV_v1.0_9142(1).ipa`

- Bundle ID: `com.spotify.client`
- Version: `9.1.42`
- Build: `914202062`
- Minimum OS: `17.0`
- Executable: `TvOSApp`
- Existing tweak: `SpotifyATVAdBlock.dylib` (~72.8 KB in the inspected archive)
- Executable load path string includes `@executable_path/SpotifyATVAdBlock.dylib`.

Strings observed in the executable include:

- `SPTPlayer`, `SPTPlayerState`, `SPTPlayerTrack`, `SPTPlayerPositionState`
- `BMPlaybackTimeObservable`, `BMPlaybackTimeObserverCancellationToken`
- `MPNowPlayingInfoCenter`
- `Lyrics_ComplianceAPI`, `Lyrics_RemoteDataSourceImpl`, `Lyrics_RepositoryAPI`, `Lyrics_RepositoryAPI20PlaybackIdDataLoader`, `Lyrics_ReachabilityAPI`

These are static string/symbol clues only. They do not prove that the classes are Objective-C runtime classes, that selectors are exposed, or that a third-party module can safely call them.

## Integration hypothesis

Vitrine's iOS implementation documents a read-only strategy that captures Spotify's `color-lyrics` response and obtains the player's clock from Spotify player state. This is a useful hypothesis for tvOS, but its source is not drop-in compatible: its documented support targets iOS Spotify builds, and class names/selectors change between Spotify versions.

## Safety boundaries

- Do not swizzle `SPTCoreURLSessionDataDelegate` or `SPTDataLoaderService` in the first integration attempt: the ad blocker already intercepts these response delegates.
- Prefer observing/copying lyrics data after the existing ad-block hook has passed the original non-ad response, or use a separate request/response path only after proving auth and compliance constraints.
- Never suppress, replace or mutate non-ad response data in the lyrics module.
- Prefer a read-only player-state observer; do not hook ad classification methods.
- Verify exact runtime classes and selectors on this exact IPA before enabling a hook.
