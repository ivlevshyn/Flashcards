import SwiftUI

struct CardCreatorView: View {

    @State var cardPrompt: String = ""
    @Binding var cardPromptDraft: String
    @State var cardAnswer: String = ""
    @Binding var cardAnswerDraft: String
    @Binding var cardCreatorShown: Bool

    let submitCard: () -> Void

    @State var invalidInput: Bool = false

    var body: some View {
        Form {
            Text("Enter Card Prompt:")
            TextField("Card prompt", text: $cardPromptDraft)
            Text("Enter Card Answer:")
            TextField("Card Answer", text: $cardAnswerDraft)
            Button("Save"){
                if (
                    cardPromptDraft.isEmpty ||
                    cardAnswerDraft.isEmpty ||
                    cardPromptDraft.allSatisfy(\.isWhitespace) ||
                    cardAnswerDraft.allSatisfy(\.isWhitespace)
                ){
                    invalidInput = true
                } else {
                    submitCard()
                    cardPromptDraft = cardPrompt
                    cardAnswer = cardAnswer
                    cardCreatorShown = false
                }
            }
            .alert("Error", isPresented: $invalidInput){
                Button("Ok"){
                    if (
                        cardPromptDraft.isEmpty || cardPromptDraft
                            .allSatisfy(\.isWhitespace)
                    ){
                        cardPromptDraft = cardPrompt
                    }
                    if (cardAnswerDraft.isEmpty || cardAnswerDraft.allSatisfy(\.isWhitespace)) {
                        cardAnswerDraft = cardAnswer
                    }
                    invalidInput = false
                }
            } message: {
                Text("Prompt or Answer cannot be empty!")
            }

            Button("Cancel"){
                cardCreatorShown = false
            }
        }
    }
}
