import Foundation
import SwiftUI

struct StudySessionView: View {
    @Environment(\.dismiss) private var dismiss

    @State var cards: [Card]
    @State var studySession: StudySession

    var shouldToggle: Bool = false

    @State var revealAnswer: Bool = false

    init(cards: [Card]) {
        self.cards = cards
        self.studySession = StudySession(cards: cards)
    }

    var body: some View {
        if(!studySession.endOfTheSession){
            VStack{
                Text(cards[studySession.currentCard].prompt).font(.title)
                Text(revealAnswer ? cards[studySession.currentCard].answer : "").font(.default)
                Button("Reveal Answer"){
                    revealAnswer.toggle()
                }
                .font(.default)
                if (revealAnswer) {
                    Button("Got It"){
                        studySession.gradeCard(correct: true)
                        revealAnswer = false
                    }
                    .font(.default)
                    Button("Review Again"){
                        studySession.gradeCard(correct: false)
                        revealAnswer = false
                    }
                    .font(.default)
                }
            }
        } else {
            VStack{
                Text("Session Done!")
                Text("Total Cards: \(studySession.totalCards)")
                Text("Cards Completed: \(studySession.cardsCompleted)")
                Text("Cards Failed: \(studySession.cardsFailed)")
                Button("Restart Session") {
                    studySession.restartSession()
                }
                Button("End Session"){
                    dismiss()
                }
            }
        }
    }
}
