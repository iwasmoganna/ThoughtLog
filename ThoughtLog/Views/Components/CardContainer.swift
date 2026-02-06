import SwiftUI

struct TagButtonView: View {
    let tag: TagEntity
    let countToday: Int
    let onIncrement: () -> Void
    let onDecrement: () -> Void
    let onLongPress: () -> Void

    var body: some View {
        VStack(spacing: 6) {
            Text(tag.name)
                .font(TLTheme.Font.body)
                .lineLimit(1)

            HStack(spacing: 0) {
                Button(action: onDecrement) {
                    Text("−")
                        .frame(maxWidth: .infinity, minHeight: 40)
                }
                .background(Color.black.opacity(0.06))

                Button(action: onIncrement) {
                    Text("+")
                        .frame(maxWidth: .infinity, minHeight: 40)
                }
                .background(Color.black.opacity(0.10))
            }
            .clipShape(RoundedRectangle(cornerRadius: TLTheme.Corner.chip, style: .continuous))

            Text("\(countToday) 回")
                .font(TLTheme.Font.caption)
                .foregroundStyle(.secondary)
        }
        .padding(10)
        .background(Color.white.opacity(0.95))
        .clipShape(RoundedRectangle(cornerRadius: TLTheme.Corner.button, style: .continuous))
        .shadow(radius: 2)
        .onLongPressGesture { onLongPress() }
    }
}
