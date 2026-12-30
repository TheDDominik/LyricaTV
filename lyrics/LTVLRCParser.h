#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@interface LTVLyricLine : NSObject
@property (nonatomic, copy) NSString *text;
@property (nonatomic) NSTimeInterval timestamp;
@end

@interface LTVLRCParser : NSObject
+ (NSArray<LTVLyricLine *> *)parse:(NSString *)source;
@end
NS_ASSUME_NONNULL_END
