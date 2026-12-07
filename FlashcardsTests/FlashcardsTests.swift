import Testing
import SwiftData
@testable import Flashcards

func generateTestCard() -> Card {
    Card(id: "test", prompt: "test", answer: "test")
}

func makeTestContainer() throws -> ModelContainer {
    let configuration = ModelConfiguration(isStoredInMemoryOnly: true)

    return try ModelContainer(
        for: Deck.self, Card.self,
        configurations: configuration
    )
}

func generateTestStudySession() -> StudySession {
    return StudySession(cards: [generateTestCard()])
}

@Test @MainActor
func deckCanBeSavedAndFetched() throws {
    let container = try makeTestContainer()
    let context = container.mainContext
    context.autosaveEnabled = false

    let deck = Deck(id: "test", title: "test", cards: [generateTestCard()])

    context.insert(deck)
    try context.save()

    let readContext = ModelContext(container)
    let decks = try readContext.fetch(FetchDescriptor<Deck>())

    #expect(decks.count == 1)

    let savedDeck = try #require(decks.first)
    #expect(savedDeck.title == "test")
    #expect(savedDeck.cards.count == 1)
}

@Test
func studySessionCorrectlyGradesCardsAndEndsSession() {
    let studySession = generateTestStudySession()
    studySession.gradeCard(correct: true)
    #expect(studySession.endOfTheSession == true)
    #expect(studySession.cardsCompleted == 1)
}
