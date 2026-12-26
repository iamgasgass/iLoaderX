#pragma once
#import <Foundation/Foundation.h>
enum { errSecSuccess = 0 };
extern const CFStringRef kSecClass, kSecClassGenericPassword, kSecAttrService, kSecAttrAccount, kSecAttrSynchronizable,
    kSecAttrSynchronizableAny, kSecReturnData, kSecValueData, kSecAttrAccessible, kSecAttrAccessibleAfterFirstUnlock;
extern OSStatus SecItemCopyMatching(CFDictionaryRef query, CFTypeRef *result);
extern OSStatus SecItemDelete(CFDictionaryRef query);
extern OSStatus SecItemAdd(CFDictionaryRef attributes, CFTypeRef *result);
