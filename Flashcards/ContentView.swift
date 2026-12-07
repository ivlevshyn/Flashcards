import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var decks: [Deck]

    @MainActor
    func saveNewDeck(newDeckName: String) throws -> Bool {
        let initialAmountOfDecks = decks.count
        let NewDeck = Deck(id: UUID().uuidString, title: newDeckName, cards: [])
        modelContext.insert(NewDeck)
        try modelContext.save()

        if decks.count == initialAmountOfDecks + 1 {
            return true
        } else {
            return false
        }
    }

    var body: some View {
        NavigationStack{
            List(decks, id: \.id){ deck in
                NavigationLink(deck.title, value: deck.id)
            }
            .navigationTitle("Decks")
            .navigationDestination(for: String.self) { deckId in
                let targetDeck = decks.first(where: {$0.id == deckId})
                DeckView(deck: targetDeck ?? Deck(id: "invaledDeckId", title: "", cards: []))
            }

            NavigationLink("Create New Deck", destination: DeckCreatorView(
                onSubmit: saveNewDeck
            ))
        }


    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Deck.self, Card.self], inMemory: true) { result in
            do {
                let container = try result.get()
                let context = container.mainContext
                context.insert(generateSampleEmptyDeck())
                context.insert(generateSampleDeckWithOneCard())
                context.insert(generateSampleDeckWithFiveCards())

                try context.save()
            } catch {
                print("Preview setup failed: \(error)")
            }
        }
}
