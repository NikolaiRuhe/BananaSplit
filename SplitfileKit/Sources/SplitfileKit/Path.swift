import Foundation

/// A simple file path, represented as a string. This implementation does
/// not support `.` (as same directory) or `..` (as parent directory)
/// elements. It can also not be empty.
public struct Path: Sendable, Hashable, CustomStringConvertible {
    public var string: Substring
}

extension Path {
    public init(_ path: Substring) throws(SplitFileError) {
        try Self.validate(path)
        self.init(validPath: path)
    }

    public var description: String { String(string) }

    fileprivate init(validPath path: Substring) {
        assert({ try! Self.validate(path); return true }())
        self.string = path
    }

    fileprivate static func validate(_ string: Substring) throws(SplitFileError) {
        if string.isEmpty { throw .illformedPath }
        if string.contains(":") { throw .illformedPath }

        let elements = string.split(
            separator: "/",
            omittingEmptySubsequences: false
        )
        precondition(!elements.isEmpty, "split returns at least one element")

        for element in elements {
            if element.isEmpty { throw .illformedPath }
            if element == "."  { throw .illformedPath }
            if element == ".." { throw .illformedPath }
        }
    }

    /// Splits at first /. Returns name of first element and remaining path,
    /// if any.
    func splitFirst() -> (Substring, Self?) {
        let pos = string.firstIndex(of: "/")
        guard let pos else { return (string, nil) }

        let firstElement = string[..<pos]
        let nextIndex = string.index(after: pos)
        return (firstElement, Self(validPath: string[nextIndex...]))
    }

    /// Splits at last /. Returns name of last element and remaining path,
    /// if any.
    func splitLast() -> (Self?, Substring) {
        let pos = string.lastIndex(of: "/")
        guard let pos else { return (nil, string) }

        let basename = string[string.index(after: pos)...]
        return (Self(validPath: string[..<pos]), basename)
    }
}
