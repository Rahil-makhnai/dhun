import SwiftUI

/// Dhun's mark, a plucked string mid-swing, as its layers in `AppIcon.icon` draw it
nonisolated struct LilyMark: Shape {
    private static let string: Path = {
        let strands = SVGPath.parse(
            "M 196 828 C 57 500 184 373 512 512 C 840 651 967 524 828 196 M 196 828 C 524 967 651 840 512 512 C 373 184 500 57 828 196 M 196 828 C 199 641 325 515 512 512 C 699 509 825 383 828 196 M 196 828 C 383 825 509 699 512 512 C 515 325 641 199 828 196"
        ).strokedPath(StrokeStyle(lineWidth: 40, lineCap: .round, lineJoin: .round))
        var knots = Path()
        for point in [CGPoint(x: 196, y: 828), CGPoint(x: 512, y: 512), CGPoint(x: 828, y: 196)] {
            knots.addEllipse(in: CGRect(x: point.x - 46, y: point.y - 46, width: 92, height: 92))
        }
        // A union, as the knots wind against the strands and would cut holes in them
        return strands.union(knots)
    }()

    func path(in rect: CGRect) -> Path {
        Self.string.applying(
            CGAffineTransform(translationX: rect.minX, y: rect.minY).scaledBy(x: rect.width / 1024, y: rect.height / 1024)
        )
    }
}
