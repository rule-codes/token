import Testing
import Text
import Token

enum `Token Tests` {}

extension `Token Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Token Tests`.Test.Unit {
    @Test
    func `init stores kind and range`() throws {
        let range = try Text.Range(start: 0, end: 5)
        let token = Token(kind: .keyword(.struct), range: range)
        #expect(token.kind == .keyword(.struct))
        #expect(token.range == range)
    }

    @Test
    func `equal tokens compare equal`() throws {
        let range = try Text.Range(start: 0, end: 6)
        let a = Token(kind: .keyword(.struct), range: range)
        let b = Token(kind: .keyword(.struct), range: range)
        #expect(a == b)
    }

    @Test
    func `tokens with different kind compare not equal`() throws {
        let range = try Text.Range(start: 0, end: 6)
        let a = Token(kind: .keyword(.struct), range: range)
        let b = Token(kind: .keyword(.enum), range: range)
        #expect(a != b)
    }

    @Test
    func `tokens with different range compare not equal`() throws {
        let a = try Token(kind: .keyword(.struct), range: Text.Range(start: 0, end: 6))
        let b = try Token(kind: .keyword(.struct), range: Text.Range(start: 7, end: 13))
        #expect(a != b)
    }

    @Test
    func `equal tokens hash to same bucket`() throws {
        let range = try Text.Range(start: 0, end: 6)
        let a = Token(kind: .keyword(.struct), range: range)
        let b = Token(kind: .keyword(.struct), range: range)
        var set: Set<Token> = [a]
        set.insert(b)
        #expect(set.count == 1)
    }
}
