#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Empty
    import Testing

    extension Allocations {
        @Test
        func `Empty init`() {
            Self.record("Empty.init()", expected: 0) {
                Benchmark.consume(Empty<Int>())
            }
        }

        @Test
        func `Empty equality`() {
            Self.record("Empty.==(_:_:)", expected: 0) {
                Benchmark.consume(Empty<Int>() == Empty<Int>())
            }
        }

        @Test
        func `Empty hash into`() {
            Self.record("Empty.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Empty<Int>().hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }
    }
#endif
