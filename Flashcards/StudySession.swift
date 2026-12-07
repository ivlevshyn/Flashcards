import Foundation

@Observable
class StudySession {
    let cards: [Card]
    var totalCards: Int
    var cardsFailed: Int
    var cardsCompleted: Int
    var currentCard: Int
    var endOfTheSession: Bool

    init(cards: [Card]) {
        self.cards = cards
        totalCards = cards.count
        cardsFailed = 0
        cardsCompleted = 0
        currentCard = 0
        endOfTheSession = false
    }

    private func increaseCurrentCard() {
        if (self.currentCard + 1 < self.totalCards){
            self.currentCard += 1
        } else if (self.currentCard + 1 == self.totalCards) {
            self.endOfTheSession = true
        }
    }

    func restartSession(){
        self.endOfTheSession = false
        self.currentCard = 0
        self.cardsCompleted = 0
        self.cardsFailed = 0
    }

    func gradeCard(correct: Bool){
        if (!self.endOfTheSession){
            if (correct) {
                if (self.cardsCompleted < self.totalCards){
                    self.cardsCompleted += 1
                    self.increaseCurrentCard()
                }
            } else {
                if (self.cardsFailed < self.totalCards){
                    self.cardsFailed += 1
                    self.increaseCurrentCard()
                }
            }
        }
    }
}
