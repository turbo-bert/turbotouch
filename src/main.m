#import <Foundation/Foundation.h>
#import <LocalAuthentication/LocalAuthentication.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        LAContext *context = [[LAContext alloc] init];
        NSError *error = nil;

        NSString *reason = @"Geschützte Aktion freigeben";

        if (argc > 1) {
            reason = [NSString stringWithUTF8String:argv[1]];
        }

        if (![context canEvaluatePolicy:LAPolicyDeviceOwnerAuthenticationWithBiometrics
                                  error:&error]) {
            fprintf(stderr, "Biometrie nicht verfügbar: %s\n",
                    [[error localizedDescription] UTF8String]);
            return 2;
        }

        dispatch_semaphore_t sema = dispatch_semaphore_create(0);
        __block BOOL success = NO;
        __block NSError *authError = nil;

        [context evaluatePolicy:LAPolicyDeviceOwnerAuthenticationWithBiometrics
                localizedReason:reason
                          reply:^(BOOL ok, NSError * _Nullable evalError) {
            success = ok;
            authError = evalError;
            dispatch_semaphore_signal(sema);
        }];

        dispatch_semaphore_wait(sema, DISPATCH_TIME_FOREVER);

        if (success) {
            return 0;
        } else {
            return 1;
        }
    }
}