import SwiftUI

struct ThoughtInputSection: View {
    @Binding var newTagName: String
    @FocusState.Binding var isFocused: Bool

    let onAdd: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: TLSpacing.sectionGap) {
            Text("何を考えたか")
                .font(TLTheme.Font.sectionTitle)

            HStack {
                TextField("タグ名を入力（例：お金、仕事…）", text: $newTagName)
                    .textFieldStyle(.roundedBorder)
                    .focused($isFocused)

                Button {
                    let trimmed = newTagName.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !trimmed.isEmpty else { return }
                    onAdd(trimmed)
                    newTagName = ""
                    isFocused = false
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
                .disabled(newTagName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}
