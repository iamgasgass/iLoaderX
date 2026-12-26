// The few declarations SignInCourier.m needs, for building it without Apple's
// SDK (build.sh). Written from the public documentation.
#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#ifndef YES
#define NULL ((void *)0)
typedef bool BOOL;
#define YES __objc_yes
#define NO __objc_no
#endif
#define nil ((void *)0)
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double NSTimeInterval;
typedef struct _NSZone NSZone;
typedef const void *CFTypeRef;
typedef const struct __CFDictionary *CFDictionaryRef;
typedef const struct __CFString *CFStringRef;
typedef const struct __CFBoolean *CFBooleanRef;
typedef int OSStatus;
typedef struct { unsigned long state; id __unsafe_unretained *itemsPtr; unsigned long *mutationsPtr; unsigned long extra[5]; } NSFastEnumerationState;
@class NSString, NSData, NSDate, NSDictionary<K, V>, NSMutableDictionary<K, V>, NSArray<T>, NSError, NSNumber, NSNotification;
typedef NSInteger NSComparisonResult;
enum { NSOrderedSame = 0 };
enum { NSUTF8StringEncoding = 4 };
enum { NSPropertyListBinaryFormat_v1_0 = 200 };

@protocol NSObject
- (BOOL)isEqual:(id)object;
- (BOOL)isKindOfClass:(Class)c;
@end
__attribute__((objc_root_class)) @interface NSObject <NSObject>
+ (instancetype)alloc;
- (instancetype)init;
+ (Class)class;
- (id)mutableCopy;
- (id)valueForKey:(NSString *)key;
- (void)setValue:(id)value forKey:(NSString *)key;
@end
@interface NSString : NSObject
- (NSUInteger)length;
- (NSData *)dataUsingEncoding:(NSUInteger)encoding;
- (instancetype)initWithData:(NSData *)data encoding:(NSUInteger)encoding;
- (NSComparisonResult)caseInsensitiveCompare:(NSString *)other;
- (NSString *)stringByAppendingPathComponent:(NSString *)component;
@end
@interface NSConstantString : NSString
@end
@interface NSData : NSObject
@property (readonly) NSUInteger length;
+ (instancetype)dataWithContentsOfFile:(NSString *)path;
- (BOOL)writeToFile:(NSString *)path atomically:(BOOL)atomically;
@end
@interface NSDate : NSObject
@property (readonly) NSTimeInterval timeIntervalSinceNow;
@end
@interface NSNumber : NSObject
+ (NSNumber *)numberWithBool:(BOOL)value;
+ (NSNumber *)numberWithInt:(int)value;
@end
@interface NSArray<T> : NSObject
@property (readonly) NSUInteger count;
@property (readonly) T firstObject;
+ (instancetype)arrayWithObjects:(const id [])objects count:(NSUInteger)count;
- (T)objectAtIndexedSubscript:(NSUInteger)index;
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state objects:(id __unsafe_unretained [])buffer count:(NSUInteger)len;
@end
@protocol NSCopying
@end
@interface NSDictionary<K, V> : NSObject
+ (instancetype)dictionaryWithObjects:(const id [])objects forKeys:(const id [])keys count:(NSUInteger)count;
- (V)objectForKeyedSubscript:(K)key;
@end
@interface NSMutableDictionary<K, V> : NSDictionary<K, V>
- (void)setObject:(V)object forKeyedSubscript:(K)key;
- (void)removeObjectForKey:(K)key;
@end
@interface NSError : NSObject
@property (readonly) NSString *domain;
@property (readonly) NSInteger code;
@end
__attribute__((objc_exception)) @interface NSException : NSObject
@property (readonly) NSString *name;
@end
@interface NSFileManager : NSObject
@property (class, readonly) NSFileManager *defaultManager;
- (BOOL)removeItemAtPath:(NSString *)path error:(NSError **)error;
- (BOOL)fileExistsAtPath:(NSString *)path;
@end
@interface NSUserDefaults : NSObject
@property (class, readonly) NSUserDefaults *standardUserDefaults;
- (id)objectForKey:(NSString *)key;
- (void)setObject:(id)value forKey:(NSString *)key;
@end
@interface NSPredicate : NSObject
+ (NSPredicate *)predicateWithFormat:(NSString *)format, ...;
@end
@interface NSPropertyListSerialization : NSObject
+ (id)propertyListWithData:(NSData *)data options:(NSUInteger)options format:(NSUInteger *)format error:(NSError **)error;
+ (NSData *)dataWithPropertyList:(id)plist format:(NSUInteger)format options:(NSUInteger)options error:(NSError **)error;
@end
@interface NSNotification : NSObject
@property (readonly) id object;
@end
@interface NSNotificationCenter : NSObject
@property (class, readonly) NSNotificationCenter *defaultCenter;
- (id)addObserverForName:(NSString *)name object:(id)object queue:(id)queue usingBlock:(void (^)(NSNotification *note))block;
- (void)removeObserver:(id)observer;
@end
extern void NSLog(NSString *format, ...);
extern NSString *NSHomeDirectory(void);
static inline id CFBridgingRelease(CFTypeRef x) { return (__bridge_transfer id)x; }

// Dispatch.
typedef struct dispatch_queue_s *dispatch_queue_t;
extern struct dispatch_queue_s _dispatch_main_q;
#define dispatch_get_main_queue() (&_dispatch_main_q)
#define DISPATCH_TIME_NOW 0ull
#define NSEC_PER_SEC 1000000000ull
extern uint64_t dispatch_time(uint64_t when, int64_t delta);
extern void dispatch_after(uint64_t when, dispatch_queue_t queue, void (^block)(void));
extern void dispatch_async(dispatch_queue_t queue, void (^block)(void));
