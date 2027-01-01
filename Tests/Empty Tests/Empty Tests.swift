import Empty
import Empty_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

enum `Empty Tests` {}

extension `Empty Tests` {
    @Suite struct `Empty values preserve zero storage and element capabilities` {
    }
}

extension `Empty Tests`.`Empty values preserve zero storage and element capabilities` {
    @Suite struct `Empty values occupy no storage` {}

    @Suite struct `Empty values support noncopyable element types` {}

    @Suite struct `Empty values remain copyable for copyable element types` {}

    @Suite struct `Empty values are interchangeable` {}
}

extension `Empty Tests`.`Empty values preserve zero storage and element capabilities`.`Empty values occupy no storage` {
    @Test
    func `An empty value occupies no storage for every element`() {
        #expect(Empty<Int>.Laws.layout())
        #expect(Empty<String>.Laws.layout())
        #expect(Empty<Token>.Laws.layout())
        #expect(Empty<View>.Laws.layout())
    }

    @Test
    func `An empty value is bitwise copyable for a bitwise copyable element`() {
        func assertBitwiseCopyable<T: BitwiseCopyable>(_: T) {}
        assertBitwiseCopyable(Empty<Int>())
    }
}

extension `Empty Tests`.`Empty values preserve zero storage and element capabilities`.`Empty values support noncopyable element types` {
    @Test
    func `empty constructs for a move-only element type`() {
        _ = Empty<Token>()
    }

    @Test
    func `An empty value of a noncopyable element is sendable`() {
        func assertSendable<T: Sendable & ~Copyable>(_: borrowing T) {}
        assertSendable(Empty<Token>())
    }

    @Test(.hang)
    func `An empty value is sendable for an element that is not`() async {
        let empty = Empty<NotSendable>()
        let equal = await Task { empty == Empty<NotSendable>() }.value
        #expect(equal)
    }
}

extension `Empty Tests`.`Empty values preserve zero storage and element capabilities`.`Empty values remain copyable for copyable element types` {
    @Test
    func `Empty is copyable when its element is copyable`() {
        let a = Empty<Int>()
        let b = a
        #expect(MemoryLayout.size(ofValue: a) == 0)
        #expect(MemoryLayout.size(ofValue: b) == 0)
    }
}

extension `Empty Tests`.`Empty values preserve zero storage and element capabilities`.`Empty values are interchangeable` {
    @Test
    func `Every empty value equals and hashes as every other`() {
        #expect(Empty<Int>.Laws.interchangeability(Empty(), Empty()))
        #expect(Set([Empty<Int>(), Empty<Int>()]).count == 1)
    }

    @Test
    func `Empty values of noncopyable and nonescapable elements are interchangeable`() {
        let noncopyable = Empty<Token>.Laws.interchangeability(Empty(), Empty())
        let nonescapable = Empty<View>.Laws.interchangeability(Empty(), Empty())
        #expect(noncopyable && nonescapable)
    }
}

private struct Token: ~Copyable {}

private struct View: ~Copyable, ~Escapable {}

private final class NotSendable {}
