import Testing
@testable import SplitfileKit

@Test func roundtrip() async throws {
    let input = sampleSplitfileString
    let sut = try Splitfile(name: "test", input.data(using: .utf8)!)
    let data = sut.fileData
    let output = String(decoding: data, as: UTF8.self)
    #expect(input == output)
}
