import ArgumentParser
import Testing

private struct Greet: ParsableCommand {
    @Argument var name: String
}

@Test func parsesArguments() throws {
    let greet = try Greet.parse(["world"])
    #expect(greet.name == "world")
}
