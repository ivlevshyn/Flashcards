import SwiftUI

struct DeckCreatorView: View {
    @Environment(\.dismiss) var dismiss

    @State var newDeckName: String = ""
    @State private var hasAttemptedSubmit: Bool = false

    var onSubmit: (String) throws -> Bool
    @State private var deckCreationResult: Bool = false

    private var isNameValid: Bool {
        !newDeckName.allSatisfy(\.isWhitespace)
    }

    var body: some View {
        Form {
            Section {
                TextField("Deck Name", text: $newDeckName)
            } footer: {
                if (hasAttemptedSubmit && !isNameValid) {
                    Text("Enter a deck name containing more than whitespace.")
                        .foregroundStyle(Color.red)
                }
            }
            Button("Create New Deck") {
                hasAttemptedSubmit = true
                guard isNameValid else { return }
                do {
                    deckCreationResult = try onSubmit(newDeckName)
                    if (deckCreationResult){
                        dismiss()
                    } else {
                        print("Error creating a deck")
                    }
                } catch {
                    print(error.localizedDescription)
                }
            }
        }
    }
}
