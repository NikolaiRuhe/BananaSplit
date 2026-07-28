import Foundation

/// A Node represents a file or a directory in a Splitfile. In case of
/// directories its `subnodes` may contain child nodes.
public struct Node: Identifiable, Sendable {
    public var id: UUID = UUID()
    public var name: String
    public var type: NodeType
    public var subnodes: [Node] = []
}

extension Node {
    public enum NodeType: Sendable {
        case file(Substring)
        case directory
    }

    func traverseFiles<Failure: Error>(
        pathPrefix: String = "",
        body: (String, Node) throws(Failure) -> Void
    ) throws(Failure) {
        assert(pathPrefix.isEmpty || pathPrefix.hasSuffix("/"))
        let path = pathPrefix + name
        switch type {
        case .file:
            try body(path, self)
        case .directory:
            for child in subnodes {
                try child.traverseFiles(
                    pathPrefix: pathPrefix + name + "/",
                    body: body
                )
            }
        }
    }

    mutating func withResolved(
        _ path: Path,
        perform operation: (inout Self) throws(SplitFileError) -> Void
    ) throws(SplitFileError) {
        guard case .directory = type else { throw .fileExists }
        let (childName, remainingPath) = path.splitFirst()
        if let childIndex = subnodes.firstIndex(where: { $0.name == childName }) {
            if let remainingPath {
                try subnodes[childIndex].withResolved(remainingPath, perform: operation)
            } else {
                try operation(&subnodes[childIndex])
            }
        } else {
            var newDir = Self(name: String(childName), type: .directory)
            if let remainingPath {
                try newDir.withResolved(remainingPath, perform: operation)
            } else {
                try operation(&newDir)
            }
            subnodes.append(newDir)
        }
    }

    mutating func writeFile(at path: Path, with contents: Substring) throws(SplitFileError) {
        let (dirPath, basename) = path.splitLast()
        if let dirPath {
            try withResolved(dirPath) { parent in
                let newFile = Self(name: String(basename), type: .file(contents))
                parent.subnodes.append(newFile)
            }
        } else {
            let newFile = Self(name: String(basename), type: .file(contents))
            subnodes.append(newFile)
        }
    }
}
