#if DEBUG
    internal import Synchronization
    #if canImport(Darwin) || os(Linux) || os(Android)
        internal import enum Kernel_Loader.Loader
    #endif
    #if canImport(Android)
        import Android
    #endif
    #if canImport(WinSDK)
        import WinSDK
    #endif
    #if _runtime(_ObjC)
        import ObjectiveC
    #endif

    extension Test {
        struct Case {}
    }
#endif
