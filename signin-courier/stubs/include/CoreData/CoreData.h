#pragma once
#import <Foundation/Foundation.h>
@interface NSEntityDescription : NSObject
@property (readonly) NSDictionary<NSString *, id> *attributesByName;
@property (readonly) NSDictionary<NSString *, id> *relationshipsByName;
+ (id)insertNewObjectForEntityForName:(NSString *)name inManagedObjectContext:(id)context;
@end
@interface NSManagedObjectModel : NSObject
@property (readonly) NSDictionary<NSString *, NSEntityDescription *> *entitiesByName;
@end
@interface NSPersistentStoreCoordinator : NSObject
@property (readonly) NSManagedObjectModel *managedObjectModel;
@property (readonly) NSArray *persistentStores;
@end
@interface NSManagedObject : NSObject
@end
@interface NSFetchRequest : NSObject
+ (instancetype)fetchRequestWithEntityName:(NSString *)name;
@property NSPredicate *predicate;
@property NSUInteger fetchLimit;
@end
enum { NSPrivateQueueConcurrencyType = 1 };
@interface NSManagedObjectContext : NSObject
- (instancetype)initWithConcurrencyType:(NSUInteger)type;
@property NSPersistentStoreCoordinator *persistentStoreCoordinator;
@property id mergePolicy;
- (void)performBlock:(void (^)(void))block;
- (NSArray *)executeFetchRequest:(NSFetchRequest *)request error:(NSError **)error;
- (BOOL)save:(NSError **)error;
@end
extern NSString *const NSPersistentStoreCoordinatorStoresDidChangeNotification;
extern id NSMergeByPropertyObjectTrumpMergePolicy;
