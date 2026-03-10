import SwiftUI

struct ForestSceneView: View {
    @EnvironmentObject var userProgress: UserProgress
    let timeOfDay: TimeOfDay
    let isCompact: Bool

    init(timeOfDay: TimeOfDay = .current, isCompact: Bool = false) {
        self.timeOfDay = timeOfDay
        self.isCompact = isCompact
    }

    private var skyGradient: LinearGradient {
        switch timeOfDay {
        case .morning:
            return LinearGradient(
                colors: [Color(red: 0.98, green: 0.85, blue: 0.70), Color(red: 0.70, green: 0.85, blue: 0.95)],
                startPoint: .top, endPoint: .bottom
            )
        case .day:
            return LinearGradient(
                colors: [Color(red: 0.55, green: 0.78, blue: 0.95), Color(red: 0.75, green: 0.90, blue: 0.98)],
                startPoint: .top, endPoint: .bottom
            )
        case .evening:
            return LinearGradient(
                colors: [Color(red: 0.95, green: 0.60, blue: 0.40), Color(red: 0.60, green: 0.50, blue: 0.70)],
                startPoint: .top, endPoint: .bottom
            )
        case .night:
            return LinearGradient(
                colors: [Color(red: 0.10, green: 0.12, blue: 0.25), Color(red: 0.15, green: 0.20, blue: 0.35)],
                startPoint: .top, endPoint: .bottom
            )
        }
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                // Sky
                skyGradient

                // Stars at night
                if timeOfDay == .night {
                    starsLayer(width: w, height: h)
                }

                // Moon at night
                if timeOfDay == .night {
                    Circle()
                        .fill(Color(red: 0.95, green: 0.95, blue: 0.85))
                        .frame(width: 30, height: 30)
                        .position(x: w * 0.8, y: h * 0.12)
                        .shadow(color: .yellow.opacity(0.3), radius: 10)
                }

                // Sun in morning/day
                if timeOfDay == .morning || timeOfDay == .day {
                    Circle()
                        .fill(Color.yellow.opacity(0.8))
                        .frame(width: timeOfDay == .morning ? 35 : 30, height: timeOfDay == .morning ? 35 : 30)
                        .position(x: timeOfDay == .morning ? w * 0.2 : w * 0.5, y: h * 0.1)
                        .shadow(color: .yellow.opacity(0.4), radius: 15)
                }

                // Mountains / hills
                hillsLayer(width: w, height: h)

                // Ground
                Rectangle()
                    .fill(groundColor)
                    .frame(height: h * 0.35)
                    .position(x: w / 2, y: h * 0.85)

                // Trees (basic forest - always present)
                treesLayer(width: w, height: h)

                // Path (unlocked)
                if userProgress.unlockedForestElements.contains(.path) {
                    pathLayer(width: w, height: h)
                }

                // Campfire
                if userProgress.unlockedForestElements.contains(.campfire) {
                    campfireView(width: w, height: h)
                }

                // Small house
                if userProgress.unlockedForestElements.contains(.smallHouse) {
                    houseView(width: w, height: h)
                }

                // Lantern
                if userProgress.unlockedForestElements.contains(.lantern) {
                    lanternView(width: w, height: h)
                }

                // Bridge
                if userProgress.unlockedForestElements.contains(.bridge) {
                    bridgeView(width: w, height: h)
                }

                // Stream
                if userProgress.unlockedForestElements.contains(.stream) {
                    streamView(width: w, height: h)
                }

                // Fireflies
                if userProgress.unlockedForestElements.contains(.fireflies) && (timeOfDay == .evening || timeOfDay == .night) {
                    firefliesLayer(width: w, height: h)
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: isCompact ? 20 : 0))
    }

    private var groundColor: Color {
        switch timeOfDay {
        case .morning: return Color(red: 0.35, green: 0.55, blue: 0.30)
        case .day: return Color(red: 0.30, green: 0.50, blue: 0.25)
        case .evening: return Color(red: 0.30, green: 0.40, blue: 0.25)
        case .night: return Color(red: 0.12, green: 0.18, blue: 0.12)
        }
    }

    // MARK: - Pixel Art Layers

    private func starsLayer(width: CGFloat, height: CGFloat) -> some View {
        let starPositions: [(CGFloat, CGFloat)] = [
            (0.1, 0.05), (0.25, 0.08), (0.4, 0.03), (0.55, 0.1),
            (0.7, 0.04), (0.85, 0.07), (0.15, 0.15), (0.6, 0.18),
            (0.35, 0.12), (0.9, 0.14), (0.05, 0.2), (0.75, 0.22)
        ]
        return ZStack {
            ForEach(0..<starPositions.count, id: \.self) { i in
                let pos = starPositions[i]
                Rectangle()
                    .fill(Color.white.opacity(0.8))
                    .frame(width: 2, height: 2)
                    .position(x: width * pos.0, y: height * pos.1)
            }
        }
    }

    private func hillsLayer(width: CGFloat, height: CGFloat) -> some View {
        let hillColor = timeOfDay == .night ?
            Color(red: 0.15, green: 0.22, blue: 0.18) :
            Color(red: 0.25, green: 0.45, blue: 0.25).opacity(0.6)

        return ZStack {
            Ellipse()
                .fill(hillColor)
                .frame(width: width * 0.8, height: height * 0.3)
                .position(x: width * 0.3, y: height * 0.68)

            Ellipse()
                .fill(hillColor.opacity(0.8))
                .frame(width: width * 0.6, height: height * 0.25)
                .position(x: width * 0.75, y: height * 0.72)
        }
    }

    private func treesLayer(width: CGFloat, height: CGFloat) -> some View {
        let treeColor = timeOfDay == .night ?
            Color(red: 0.10, green: 0.25, blue: 0.12) :
            Color(red: 0.18, green: 0.42, blue: 0.18)
        let trunkColor = Color(red: 0.4, green: 0.28, blue: 0.15)

        let treePositions: [(CGFloat, CGFloat, CGFloat)] = [
            (0.15, 0.58, 1.0), (0.30, 0.55, 1.2), (0.50, 0.56, 1.1),
            (0.70, 0.54, 1.3), (0.85, 0.57, 0.9), (0.42, 0.60, 0.8),
        ]

        return ZStack {
            ForEach(0..<treePositions.count, id: \.self) { i in
                let t = treePositions[i]
                let scale = t.2
                let x = width * t.0
                let y = height * t.1

                // Trunk
                Rectangle()
                    .fill(trunkColor)
                    .frame(width: 6 * scale, height: 20 * scale)
                    .position(x: x, y: y + 10 * scale)

                // Foliage (pixel triangle approximation)
                VStack(spacing: -2) {
                    PixelTriangle(color: treeColor, baseWidth: 18 * scale, height: 14 * scale)
                    PixelTriangle(color: treeColor.opacity(0.9), baseWidth: 24 * scale, height: 14 * scale)
                    PixelTriangle(color: treeColor.opacity(0.8), baseWidth: 30 * scale, height: 14 * scale)
                }
                .position(x: x, y: y - 16 * scale)
            }
        }
    }

    private func pathLayer(width: CGFloat, height: CGFloat) -> some View {
        let pathColor = Color(red: 0.55, green: 0.45, blue: 0.30)
        return Path { path in
            path.move(to: CGPoint(x: width * 0.45, y: height))
            path.addCurve(
                to: CGPoint(x: width * 0.55, y: height * 0.65),
                control1: CGPoint(x: width * 0.48, y: height * 0.85),
                control2: CGPoint(x: width * 0.52, y: height * 0.75)
            )
        }
        .stroke(pathColor, lineWidth: 8)
        .opacity(0.6)
    }

    private func campfireView(width: CGFloat, height: CGFloat) -> some View {
        let x = width * 0.5
        let y = height * 0.72
        return ZStack {
            // Logs
            Rectangle()
                .fill(Color(red: 0.4, green: 0.25, blue: 0.1))
                .frame(width: 16, height: 4)
                .rotationEffect(.degrees(20))
                .position(x: x - 2, y: y + 4)

            Rectangle()
                .fill(Color(red: 0.45, green: 0.28, blue: 0.12))
                .frame(width: 16, height: 4)
                .rotationEffect(.degrees(-20))
                .position(x: x + 2, y: y + 4)

            // Flames
            Ellipse()
                .fill(Color.orange.opacity(0.8))
                .frame(width: 10, height: 14)
                .position(x: x, y: y - 4)

            Ellipse()
                .fill(Color.yellow.opacity(0.6))
                .frame(width: 6, height: 8)
                .position(x: x, y: y - 6)

            // Glow
            if timeOfDay == .night || timeOfDay == .evening {
                Circle()
                    .fill(Color.orange.opacity(0.15))
                    .frame(width: 60, height: 60)
                    .position(x: x, y: y)
            }
        }
    }

    private func houseView(width: CGFloat, height: CGFloat) -> some View {
        let x = width * 0.78
        let y = height * 0.62
        return ZStack {
            // Walls
            Rectangle()
                .fill(Color(red: 0.55, green: 0.40, blue: 0.25))
                .frame(width: 28, height: 22)
                .position(x: x, y: y + 6)

            // Roof
            PixelTriangle(color: Color(red: 0.5, green: 0.2, blue: 0.15), baseWidth: 36, height: 16)
                .position(x: x, y: y - 10)

            // Door
            Rectangle()
                .fill(Color(red: 0.35, green: 0.22, blue: 0.12))
                .frame(width: 8, height: 12)
                .position(x: x, y: y + 11)

            // Window
            Rectangle()
                .fill(timeOfDay == .night ? Color.yellow.opacity(0.7) : Color(red: 0.7, green: 0.85, blue: 0.95))
                .frame(width: 6, height: 6)
                .position(x: x + 8, y: y + 2)
        }
    }

    private func lanternView(width: CGFloat, height: CGFloat) -> some View {
        let x = width * 0.38
        let y = height * 0.63
        return ZStack {
            // Pole
            Rectangle()
                .fill(Color(red: 0.3, green: 0.3, blue: 0.3))
                .frame(width: 3, height: 24)
                .position(x: x, y: y + 4)

            // Light
            Circle()
                .fill(timeOfDay == .night ? Color.yellow.opacity(0.8) : Color.yellow.opacity(0.4))
                .frame(width: 8, height: 8)
                .position(x: x, y: y - 8)

            if timeOfDay == .night || timeOfDay == .evening {
                Circle()
                    .fill(Color.yellow.opacity(0.1))
                    .frame(width: 30, height: 30)
                    .position(x: x, y: y - 6)
            }
        }
    }

    private func bridgeView(width: CGFloat, height: CGFloat) -> some View {
        let x = width * 0.6
        let y = height * 0.78
        return ZStack {
            // Bridge planks
            Rectangle()
                .fill(Color(red: 0.50, green: 0.35, blue: 0.20))
                .frame(width: 30, height: 6)
                .position(x: x, y: y)

            // Railings
            Rectangle()
                .fill(Color(red: 0.45, green: 0.30, blue: 0.15))
                .frame(width: 2, height: 10)
                .position(x: x - 14, y: y - 5)

            Rectangle()
                .fill(Color(red: 0.45, green: 0.30, blue: 0.15))
                .frame(width: 2, height: 10)
                .position(x: x + 14, y: y - 5)

            // Top rail
            Rectangle()
                .fill(Color(red: 0.45, green: 0.30, blue: 0.15))
                .frame(width: 30, height: 2)
                .position(x: x, y: y - 9)
        }
    }

    private func streamView(width: CGFloat, height: CGFloat) -> some View {
        let streamColor = timeOfDay == .night ?
            Color(red: 0.15, green: 0.25, blue: 0.45) :
            Color(red: 0.4, green: 0.65, blue: 0.85)

        return Path { path in
            path.move(to: CGPoint(x: width * 0.55, y: height * 0.75))
            path.addCurve(
                to: CGPoint(x: width * 0.65, y: height * 0.95),
                control1: CGPoint(x: width * 0.60, y: height * 0.82),
                control2: CGPoint(x: width * 0.58, y: height * 0.90)
            )
        }
        .stroke(streamColor.opacity(0.6), lineWidth: 6)
    }

    private func firefliesLayer(width: CGFloat, height: CGFloat) -> some View {
        let positions: [(CGFloat, CGFloat)] = [
            (0.2, 0.5), (0.35, 0.45), (0.55, 0.48),
            (0.7, 0.52), (0.45, 0.55), (0.8, 0.46),
            (0.25, 0.58), (0.6, 0.42)
        ]
        return ZStack {
            ForEach(0..<positions.count, id: \.self) { i in
                FireflyDot()
                    .position(x: width * positions[i].0, y: height * positions[i].1)
            }
        }
    }
}

// MARK: - Pixel Triangle Shape

struct PixelTriangle: View {
    let color: Color
    let baseWidth: CGFloat
    let height: CGFloat

    var body: some View {
        Triangle()
            .fill(color)
            .frame(width: baseWidth, height: height)
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Firefly Dot

struct FireflyDot: View {
    @State private var opacity: Double = 0.2

    var body: some View {
        Circle()
            .fill(Color.yellow)
            .frame(width: 4, height: 4)
            .opacity(opacity)
            .shadow(color: .yellow.opacity(0.5), radius: 4)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: Double.random(in: 1.5...3.0))
                    .repeatForever(autoreverses: true)
                    .delay(Double.random(in: 0...2.0))
                ) {
                    opacity = 0.9
                }
            }
    }
}
