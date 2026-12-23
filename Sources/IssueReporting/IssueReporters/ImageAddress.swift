#if canImport(os)
    // SAFETY: the pointer is the address of a loaded image; it is never written through.
    @usableFromInline
    @safe
    struct ImageAddress: @unchecked Sendable {
        @usableFromInline let pointer: UnsafeRawPointer
    }
#endif
