#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Text
    import Token

    extension Allocations {
        @Test
        func `Token init makes no allocation`() {
            Self.record("Token.init(kind:range:)", expected: 0) {
                do {
                    Benchmark.consume(Token(kind: .keyword(.struct), range: try Text.Range(start: 0, end: 6)))
                } catch {}
            }
        }
    }
#endif
