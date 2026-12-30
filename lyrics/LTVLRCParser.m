#import "LTVLRCParser.h"
#import <math.h>

@implementation LTVLyricLine
@end

@implementation LTVLRCParser
+ (NSArray<LTVLyricLine *> *)parse:(NSString *)source {
    if (![source isKindOfClass:NSString.class] || source.length == 0) return @[];
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"\\[(\\d{1,3}):(\\d{2})(?:\\.(\\d{1,3}))?\\]"
                                                                           options:0 error:NULL];
    NSMutableArray<LTVLyricLine *> *lines = [NSMutableArray array];
    for (NSString *raw in [source componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
        NSString *line = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
        if (!line.length) continue;
        NSArray<NSTextCheckingResult *> *matches = [regex matchesInString:line options:0 range:NSMakeRange(0, line.length)];
        if (!matches.count) continue; // Ignore metadata tags and untimed lines in v1.
        NSTextCheckingResult *last = matches.lastObject;
        NSString *text = [[line substringFromIndex:NSMaxRange(last.range)] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        for (NSTextCheckingResult *match in matches) {
            NSInteger minutes = [[line substringWithRange:[match rangeAtIndex:1]] integerValue];
            NSInteger seconds = [[line substringWithRange:[match rangeAtIndex:2]] integerValue];
            double fraction = 0;
            if ([match rangeAtIndex:3].location != NSNotFound) {
                NSString *digits = [line substringWithRange:[match rangeAtIndex:3]];
                fraction = digits.doubleValue / pow(10.0, digits.length);
            }
            LTVLyricLine *item = [LTVLyricLine new];
            item.timestamp = minutes * 60.0 + seconds + fraction;
            item.text = text;
            [lines addObject:item];
        }
    }
    [lines sortUsingComparator:^NSComparisonResult(LTVLyricLine *a, LTVLyricLine *b) {
        if (a.timestamp < b.timestamp) return NSOrderedAscending;
        if (a.timestamp > b.timestamp) return NSOrderedDescending;
        return NSOrderedSame;
    }];
    return [lines copy];
}
@end
