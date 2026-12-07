import Foundation
import SwiftUI
import SwiftData

struct DeckView: View {
    @Environment(\.modelContext) private var modelContext
    var deck: Deck

    @State var newCardPrompt: String = ""
    @State var newCardAnswer: String = ""
    @State var cardCreatorShown: Bool = false

    func submitCard() {
        deck.addCard(cardPrompt: newCardPrompt, cardAnswer: newCardAnswer)
    }

    init(deck: Deck) {
        self.deck = deck
    }

    func cleanInputFields(){
        newCardPrompt = ""
        newCardAnswer = ""
    }

    var body: some View {
        VStack {
            if(!deck.cards.isEmpty){
                NavigationLink("Start learning session"){
                    StudySessionView(cards: deck.cards)
                }
            } else {
                Text("Empty Deck")
            }

            List(deck.cards, id: \.id) { card in
                Text(card.prompt)
                Text(card.answer)
                NavigationLink("Edit Card"){
                    CardEditView(
                        cardPromptDraft: card.prompt,
                        cardAnswerDraft: card.answer,
                        cardId: card.id,
                        confirmAction: deck.editCard
                    )
                }
                Button("Delete card"){
                    deck.deleteCard(cardId: card.id, context: modelContext)
                }
            }

            Button("Add Card"){
                cardCreatorShown = true
            }
            .sheet(
                isPresented: $cardCreatorShown,
                onDismiss: cleanInputFields
            ) {
                CardCreatorView(
                    cardPromptDraft: $newCardPrompt,
                    cardAnswerDraft: $newCardAnswer,
                    cardCreatorShown: $cardCreatorShown,
                    submitCard: submitCard
                )
            }
        }
    }
}

