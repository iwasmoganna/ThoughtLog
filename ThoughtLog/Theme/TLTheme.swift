import SwiftUI

enum TLTheme {
    enum Corner {
        static let card: CGFloat = 20
        static let button: CGFloat = 16
        static let chip: CGFloat = 12
    }

    enum Shadow {
        static let radius: CGFloat = 4
        static let y: CGFloat = 2
    }

    enum Font {
        static let pageTitle: Font = .headline
        static let sectionTitle: Font = .headline
        static let body: Font = .subheadline
        static let caption: Font = .caption
    }
}
