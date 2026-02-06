import SwiftUI

struct PeriodSelectorView: View {
    @Binding var selected: PeriodOption

    var body: some View {
        Picker("期間", selection: $selected) {
            ForEach(PeriodOption.allCases) { option in
                Text(option.displayName).tag(option)
            }
        }
        .pickerStyle(.segmented)
    }
}
