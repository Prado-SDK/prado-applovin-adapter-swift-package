// AppLovin MAX finds the adapter classes by name at runtime, so nothing references them at link time
// and a static link without -ObjC leaves them out. Referencing their class symbols here makes the
// linker load them. A class missing from the adapter binary fails the app's link.
extern char OBJC_CLASS_$_PradoMediationAdapter;

__attribute__((used)) static void *const pradoApplovinAdapterClasses[] = {
    &OBJC_CLASS_$_PradoMediationAdapter,
};
