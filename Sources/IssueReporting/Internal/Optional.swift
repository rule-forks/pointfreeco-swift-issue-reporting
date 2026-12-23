import Foundation

extension String? {
    @usableFromInline
    func withAppHostWarningIfNeeded() -> String? {
        guard let self
        else {
            let warning = "".withAppHostWarningIfNeeded()
            return warning.isEmpty ? nil : warning
        }
        return self.withAppHostWarningIfNeeded()
    }
}
