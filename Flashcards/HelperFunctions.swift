import Foundation

func generateSampleEmptyDeck() -> Deck {
    return Deck(id: "SampleEmptyDeck", title: "Sample Empty Deck", cards: [])
}

func generateSampleDeckWithOneCard() -> Deck {
    return Deck(
        id: "SampleSingleCardDeck",
        title: "Sample Single Card Deck",
        cards: [Card(id: "SampleCardOne", prompt: "Sample Card 1 Prompt", answer: "Sample Card 1 Answer")]
    )
}

func generateSampleDeckWithFiveCards() -> Deck {
    return Deck(
        id: "SampleDeckWithFiveCards",
        title: "Sample Five Cards Deck",
        cards: [
            Card(id: "SampleCardOne", prompt: "Sample Card 1 Prompt", answer: "Sample Card 1 Answer"),
            Card(id: "SampleCardTwo", prompt: "Sample Card 2 Prompt", answer: "Sample Card 2 Answer"),
            Card(id: "SampleCardThree", prompt: "Sample Card 3 Prompt", answer: "Sample Card 3 Answer"),
            Card(id: "SampleCardFour", prompt: "Sample Card 4 Prompt", answer: "Sample Card 4 Answer"),
            Card(id: "SampleCardFive", prompt: "Sample Card 5 Extremely Large Long Ultra Plus Max Big Never Ending Giant Prompt", answer: "Sample Card 5 Answer")
        ]
    )
}


func generateCustomDeck() -> Deck {
    return Deck(id: "CustomDeck", title: "Custom Deck", cards: [])
}
