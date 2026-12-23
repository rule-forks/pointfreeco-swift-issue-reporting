import Foundation

#if canImport(WinSDK)
    import WinSDK
#endif

@usableFromInline
func printError(_ message: String) {
    #if os(Linux) || os(Android)
        var rest = ArraySlice("\(message)\n".utf8)
        while !rest.isEmpty {
            let written = rest.withUnsafeBytes { buffer in
                unsafe write(STDERR_FILENO, buffer.baseAddress, buffer.count)
            }
            guard written > 0 else { return }
            rest = rest.dropFirst(written)
        }
    #else
        unsafe fputs("\(message)\n", stderr)
    #endif
}
