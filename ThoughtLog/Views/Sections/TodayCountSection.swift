import SwiftUI

struct TodayCountSection: View {
    let tags: [TagEntity]
    let todayCount: (TagEntity) -> Int
    let onIncrement: (TagEntity) -> Void
    let onDecrement: (TagEntity) -> Void
    let onLongPress: (TagEntity) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: TLSpacing.sectionGap) {
            Text("今日のカウント")
                .font(TLTheme.Font.sectionTitle)

            if tags.isEmpty {
                Text("まだタグがありません。上のフィールドから追加してください。")
                    .font(TLTheme.Font.caption)
                    .foregroundStyle(.secondary)
            } else {
                LazyVGrid(
                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                    spacing: 12
                ) {
                    ForEach(tags) { tag in
                        TagButtonView(
                            tag: tag,
                            countToday: todayCount(tag),
                            onIncrement: { onIncrement(tag) },
                            onDecrement: { onDecrement(tag) },
                            onLongPress: { onLongPress(tag) }
                        )
                    }
                }
            }
        }
    }
}
