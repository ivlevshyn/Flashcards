import Foundation

struct CardCreator {
    private var card: Card
    var cardPrompt: String
    var cardAnswer: String

    func validateCardPrompt(prompt: String) -> Bool {
        return !prompt.isEmpty
    }

    func validateCardAnswer(prompt: String) -> Bool {
        return !prompt.isEmpty
    }
}
