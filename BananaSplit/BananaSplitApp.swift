import SwiftUI

@main
struct BananaSplitApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: BananaSplitDocument()) { file in
            ContentView(document: file.$document)
        }
    }
}
