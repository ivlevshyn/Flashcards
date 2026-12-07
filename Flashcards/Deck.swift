import Foundation
import SwiftData

@Model
class Deck: Identifiable {
    var id: String
    var title: String
    var cards: [Card]

    init(id: String, title: String, cards: [Card]) {
        self.id = id
        self.title = title
        self.cards = cards
    }

    func addCard(cardPrompt: String, cardAnswer: String){
        cards
            .append(
                Card(
                    id: UUID().uuidString,
                    prompt: cardPrompt,
                    answer: cardAnswer
                )
            )
        
    }

    func deleteCard(cardId: String, context: ModelContext){
        guard let card = cards.first(where: { $0.id == cardId }) else {
            return
        }
        cards.removeAll(where: { $0.id == cardId })
        context.delete(card)
    }

    func editCard(cardId: String, newCardPrompt: String, newCardAnswer: String) -> Bool{
        guard let target = cards.first(where: { $0.id == cardId }) else {
            return false
        }
        target.setNewPrompt(newPrompt: newCardPrompt)
        target.setNewAnswer(newAnswer: newCardAnswer)
        if (target.prompt == newCardPrompt && target.answer == newCardAnswer){
            return true
        } else {
            return false
        }
    }
}
