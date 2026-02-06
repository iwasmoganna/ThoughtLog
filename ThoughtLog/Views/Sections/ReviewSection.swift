import SwiftUI

struct ReviewSection: View {
    @Binding var selectedPeriod: PeriodOption

    let tagTop3: [(TagEntity, Int)]
    let resolvedTop3: [ResolvedIssue]
    let getTagName: (UUID) -> String

    var body: some View {
        VStack(alignment: .leading, spacing: TLSpacing.sectionGap) {
            Text("振り返り")
                .font(TLTheme.Font.sectionTitle)

            PeriodSelectorView(selected: $selectedPeriod)

            TagCountChartView(data: tagTop3)

            ResolvedIssuesChartView(
                issues: resolvedTop3,
                getTagName: getTagName
            )
        }
    }
}
