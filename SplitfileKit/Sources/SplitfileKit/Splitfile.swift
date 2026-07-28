import Foundation

public struct Splitfile: Sendable {
    public var name: String
    public var root: Node
}

public enum SplitFileError: Error, Sendable {
    case unknownStringEncoding
    case pathUsedMultipleTimes
    case pathIsEmpty
    case illformedPath
    case fileExists
}
