import SwiftUI
import SplitfileKit
import UniformTypeIdentifiers

nonisolated struct BananaSplitDocument: FileDocument {
    var file: Splitfile

    init() {
        file = try! Splitfile(name: "New Document", Data())
    }

    init(_ file: Splitfile) {
        self.file = file
    }

    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents else {
            throw CocoaError(.fileReadCorruptFile)
        }
        file = try Splitfile(name: configuration.file.filename ?? "unknown", data)
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = file.fileData
        return .init(regularFileWithContents: data)
    }

    static let readableContentTypes = [
        UTType(importedAs: "de.savoysoftware.splitfile")
    ]
}
