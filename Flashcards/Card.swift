import Foundation
import SwiftData

@Model
class Card : Identifiable {
    var id: String
    private(set) var prompt: String
    private(set) var answer: String

    init(id: String, prompt: String, answer: String) {
        self.id = id
        self.prompt = prompt
        self.answer = answer
    }

    func setNewPrompt(newPrompt: String) {
        prompt = newPrompt
    }

    func setNewAnswer(newAnswer: String) {
        answer = newAnswer
    }
}

