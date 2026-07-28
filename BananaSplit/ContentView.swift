import SwiftUI
import SplitfileKit

struct ContentView: View {
    @Binding var document: BananaSplitDocument

    var body: some View {
        List {
            OutlineGroup(document.file.root.subnodes, children: \.children) { node in
                Label(node.name, systemImage: node.children != nil ? "folder" : "doc")
            }
        }
    }
}

#Preview {
    ContentView(document: .constant(BananaSplitDocument(.sample)))
}

extension Node {
    var children: [Self]? {
        if case .directory = type {
            subnodes
        } else {
            nil
        }
    }
}
