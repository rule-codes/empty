@frozen
public struct Empty<Element: ~Copyable & ~Escapable>: ~Copyable, ~Escapable {

    @inlinable
    @_lifetime(immortal)
    public init() {}
}

extension Empty: Swift::Copyable where Element: Swift::Copyable & ~Escapable {}

extension Empty: Swift::Escapable where Element: Swift::Escapable & ~Copyable {}

extension Empty: Swift::Sendable where Element: ~Copyable & ~Escapable {}

extension Empty: Swift::BitwiseCopyable where Element: Swift::BitwiseCopyable {}

extension Empty: Swift::Equatable where Element: ~Copyable & ~Escapable {

    @inlinable
    public static func == (lhs: borrowing Empty, rhs: borrowing Empty) -> Bool {
        true
    }
}

extension Empty: Swift::Hashable where Element: ~Copyable & ~Escapable {

    @inlinable
    public borrowing func hash(into hasher: inout Hasher) {}
}
