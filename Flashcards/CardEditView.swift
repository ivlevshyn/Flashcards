import SwiftUI

struct CardEditView: View {
    @Environment(\.dismiss) private var dismiss

    @State var cardPrompt: String = ""
    @State var cardPromptDraft: String = ""
    @State var cardAnswer: String = ""
    @State var cardAnswerDraft: String = ""
    let cardId: String

    let confirmAction: (String, String, String) -> Bool

    @State var invalidInput: Bool = false
    @State var cardEditResult: Bool = false

    var body: some View {
        Form {
            Text("Card Prompt")
            TextField("Card Prompt", text: $cardPromptDraft)
            Text("Card Answer")
            TextField("Card Answer", text: $cardAnswerDraft)
            Button("Confirm Edit"){
                if (cardPromptDraft.isEmpty || cardAnswerDraft.isEmpty || cardPromptDraft.allSatisfy(\.isWhitespace) || cardAnswerDraft.allSatisfy(\.isWhitespace)) {
                    invalidInput = true
                } else {
                    cardPrompt = cardPromptDraft
                    cardEditResult = confirmAction(
                        cardId,
                        cardPromptDraft,
                        cardAnswerDraft
                    )
                    if (cardEditResult) {
                        dismiss()
                    } else {
                        print("Error editing card")
                    }
                }

            }
            .alert("Error", isPresented: $invalidInput){
                Button("Ok"){
                    if (cardPromptDraft.isEmpty || cardPromptDraft.allSatisfy(\.isWhitespace)){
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
            Button("Discard Edit"){
                cardPromptDraft = cardPrompt
                cardAnswerDraft = cardAnswer
                dismiss()
            }
        }
    }
}
