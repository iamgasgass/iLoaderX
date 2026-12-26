// See SignInCourier.m. Only what its tests call.
#import <Foundation/Foundation.h>

/// Stores one Keychain item; false when iOS refuses.
typedef BOOL (^SICKeychainWrite)(NSString *service, NSString *key, NSData *value);
/// Reads one Keychain item; nil when there is none.
typedef NSData *(^SICKeychainRead)(NSString *service, NSString *key);

/// Takes in the note at `path`: its Keychain items and settings now, its
/// account and team once the app opens its database. Returns whether it did
/// anything.
BOOL SICDeliver(NSString *path, NSUserDefaults *defaults, SICKeychainRead read, SICKeychainWrite write);
