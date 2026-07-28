import Foundation

extension Splitfile {
    public init(name: String, _ data: Data) throws(SplitFileError) {
        self.name = name
        self.root = .init(name: ".", type: .directory)
        let files = try readFlatFiles(from: data)
        try buildFileTree(from: files)
    }

    fileprivate mutating func readFlatFiles(from data: Data) throws(SplitFileError) -> [(Path, Substring)] {
        guard let input = String(data: data, encoding: .utf8) else {
            throw .unknownStringEncoding
        }

        var files: [(Path, Substring)] = []
        func addFile(end: Substring.Index) throws(SplitFileError) {
            guard let previous else { return }
            let path = try Path(previous.output.path)
            if files.contains(where: { $0.0 == path }) {
                throw .pathUsedMultipleTimes
            }
            files.append((path, input[previous.range.upperBound ..< end]))
        }

        var previous: Regex<Regex<(Substring, path: Substring)>.RegexOutput>.Match? = nil
        for match in input.matches(of: Self.regex) {
            defer { previous = match }
            try addFile(end: match.range.lowerBound)
        }
        try addFile(end: input.endIndex)
        return files
    }

    fileprivate mutating func buildFileTree(from files: [(Path, Substring)]) throws(SplitFileError) {
        for (path, contents) in files {
            try root.writeFile(at: path, with: contents)
        }
    }

    fileprivate static nonisolated(unsafe) let regex = #/^//--- (?<path>[^\n]+)\n/#
        .anchorsMatchLineEndings()
        .dotMatchesNewlines()
}
