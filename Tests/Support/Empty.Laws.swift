public import Empty

extension Empty where Element: ~Copyable & ~Escapable {

    @frozen
    public enum Laws {}
}

extension Empty.Laws where Element: ~Copyable & ~Escapable {

    @inlinable
    public static func layout() -> Bool {
        MemoryLayout<Empty<Element>>.size == 0
    }

    @inlinable
    public static func interchangeability(
        _ lhs: borrowing Empty<Element>,
        _ rhs: borrowing Empty<Element>
    ) -> Bool {
        var lhsHasher = Hasher()
        var rhsHasher = Hasher()
        lhs.hash(into: &lhsHasher)
        rhs.hash(into: &rhsHasher)
        return lhs == rhs && lhsHasher.finalize() == rhsHasher.finalize()
    }
}
