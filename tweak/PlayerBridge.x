// LyricaTV player bridge — diagnostic-first implementation.
// This file deliberately does not hook Spotify's network delegates or modify playback.
// The only hook is SPTEsperantoPlayer.addPlayerObserver:, which Vitrine documents as the
// player's observer registration point and which is present in the supplied 9.1.42 binary.
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import <objc/message.h>

static const void *LyricaTVObserverKey = &LyricaTVObserverKey;

@interface LTVPlayerObserver : NSObject
@end

@implementation LTVPlayerObserver
- (void)player:(id)player stateDidChange:(id)state {
    @autoreleasepool {
        id track = [state respondsToSelector:NSSelectorFromString(@"track")] ? [state valueForKey:@"track"] : nil;
        id uri = [track respondsToSelector:NSSelectorFromString(@"URI")] ? [track valueForKey:@"URI"] : nil;
        NSString *trackURI = [uri isKindOfClass:NSString.class] ? uri :
            ([uri isKindOfClass:NSURL.class] ? [uri absoluteString] : nil);
        NSString *title = [track respondsToSelector:NSSelectorFromString(@"trackTitle")] ?
            [track valueForKey:@"trackTitle"] : nil;
        NSString *artist = [track respondsToSelector:NSSelectorFromString(@"artistName")] ?
            [track valueForKey:@"artistName"] : nil;
        NSNumber *position = [state respondsToSelector:NSSelectorFromString(@"position")] ?
            @([[state valueForKey:@"position"] doubleValue]) : nil;
        NSNumber *duration = [state respondsToSelector:NSSelectorFromString(@"duration")] ?
            @([[state valueForKey:@"duration"] doubleValue]) : nil;
        NSNumber *playing = [state respondsToSelector:NSSelectorFromString(@"isPlaying")] ?
            @([[state valueForKey:@"isPlaying"] boolValue]) : nil;
        NSNumber *paused = [state respondsToSelector:NSSelectorFromString(@"isPaused")] ?
            @([[state valueForKey:@"isPaused"] boolValue]) : nil;

        // Do not log auth headers, account identifiers, or raw request/response bodies.
        NSLog(@"[LyricaTV] player-state title=%@ artist=%@ uri=%@ position=%@ duration=%@ playing=%@ paused=%@",
              title ?: @"<nil>", artist ?: @"<nil>", trackURI ?: @"<nil>",
              position ?: @"<nil>", duration ?: @"<nil>", playing ?: @"<nil>", paused ?: @"<nil>");
        NSDictionary *snapshot = @{
            @"uri": trackURI ?: NSNull.null,
            @"title": title ?: NSNull.null,
            @"artist": artist ?: NSNull.null,
            @"position": position ?: NSNull.null,
            @"duration": duration ?: NSNull.null,
            @"playing": playing ?: NSNull.null,
            @"paused": paused ?: NSNull.null
        };
        [[NSNotificationCenter defaultCenter] postNotificationName:@"LyricaTVPlayerStateDidChange"
                                                            object:nil userInfo:snapshot];
    }
}
@end

%hook SPTEsperantoPlayer
- (void)addPlayerObserver:(id)observer {
    %orig;
    if (!objc_getAssociatedObject(self, LyricaTVObserverKey)) {
        LTVPlayerObserver *bridge = [LTVPlayerObserver new];
        objc_setAssociatedObject(self, LyricaTVObserverKey, bridge, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        %orig(bridge);
        NSLog(@"[LyricaTV] attached diagnostic player observer to %@", NSStringFromClass(object_getClass(self)));
    }
}
%end

%ctor {
    @autoreleasepool {
        if (objc_getClass("SPTEsperantoPlayer") &&
            class_getInstanceMethod(objc_getClass("SPTEsperantoPlayer"), @selector(addPlayerObserver:))) {
            %init;
            NSLog(@"[LyricaTV] player bridge initialized (diagnostic mode)");
        } else {
            NSLog(@"[LyricaTV] player bridge unavailable: expected class/selector not found");
        }
    }
}
