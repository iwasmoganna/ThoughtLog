import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TagLogViewModel()

    @State private var newTagName: String = ""
    @State private var longPressedTag: TagEntity? = nil
    @State private var showResolveAlert: Bool = false
    @FocusState private var isTagNameFocused: Bool

    var body: some View {
        // 2ページ縦スナップ：まずは「壊れない」方式（TabView page）で固定
        TabView {
            page1
            page2
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .rotationEffect(.degrees(-90))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            viewModel.backgroundColor()
                .ignoresSafeArea()
        )
        .alert("解決しましたか？", isPresented: $showResolveAlert, presenting: longPressedTag) { tag in
            Button("いいえ", role: .cancel) { }
            Button("はい") { viewModel.resolve(tag: tag) }
        } message: { tag in
            Text("「\(tag.name)」についての悩みは解決しましたか？")
        }
    }

    private var page1: some View {
        ZStack {
            viewModel.backgroundColor().ignoresSafeArea()

            CardContainer(background: viewModel.backgroundColor()) {
                VStack(alignment: .leading, spacing: TLSpacing.pageGap) {
                    ThoughtInputSection(
                        newTagName: $newTagName,
                        isFocused: $isTagNameFocused
                    ) { name in
                        viewModel.addTag(name: name)
                    }

                    Divider()

                    TodayCountSection(
                        tags: viewModel.tags,
                        todayCount: { viewModel.todayCount(for: $0) },
                        onIncrement: { viewModel.increment(tag: $0) },
                        onDecrement: { viewModel.decrement(tag: $0) },
                        onLongPress: { tag in
                            longPressedTag = tag
                            showResolveAlert = true
                        }
                    )
                }
            }
            .padding(.top, 24)
            .contentShape(Rectangle())
            .onTapGesture {
                isTagNameFocused = false
            }
        }
        .rotationEffect(.degrees(90))
    }

    private var page2: some View {
        ZStack {
            viewModel.backgroundColor().ignoresSafeArea()

            CardContainer(background: AnyView(Color.white.opacity(0.85))) {
                ReviewSection(
                    selectedPeriod: $viewModel.selectedPeriod,
                    tagTop3: viewModel.tagCountsForSelectedPeriodTop3(),
                    resolvedTop3: viewModel.resolvedIssuesForSelectedPeriodTop3(),
                    getTagName: viewModel.tagName(for:)
                )
            }
            .padding(.bottom, 24)
        }
        .rotationEffect(.degrees(90))
    }
}
