import Foundation

extension Splitfile {
    public var fileData: Data {
        var output = ""

        for child in root.subnodes {
            child.traverseFiles { path, fileNode in
                if case .file(let contents) = fileNode.type {
                    output += "//--- \(path)\n"
                    output += contents
                }
            }
        }
        return output.data(using: .utf8)!
    }
}
