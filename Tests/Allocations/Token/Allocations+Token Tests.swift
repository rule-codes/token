#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Text
    import Token

    extension Allocations {
        @Test
        func `Token init makes no allocation`() {
            Self.record("Token.init(kind:range:)", expected: 0) {
                Benchmark.consume(try? Token(kind: .keyword(.struct), range: Text.Range(start: 0, end: 6)))
            }
        }
    }
#endif
