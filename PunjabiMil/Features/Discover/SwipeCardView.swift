//
//  SwipeCardView.swift
//  PunjabiMil
//

import SwiftUI

struct SwipeCardView: View {
    let profile: UserProfile
    let onSwipe: (SwipeDirection) -> Void

    @State private var offset: CGSize = .zero
    @State private var isShowingDetail = false

    enum SwipeDirection {
        case left, right
    }

    private var swipeProgress: CGFloat {
        offset.width / 150
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            // Photo area
            photoSection

            // Bottom info overlay
            infoOverlay

            // LIKE / NOPE stamps
            stampOverlays
        }
        .clipShape(RoundedRectangle(cornerRadius: PMLayout.cornerRadiusLarge, style: .continuous))
        .shadow(
            color: .black.opacity(0.12),
            radius: 16,
            x: 0,
            y: 8
        )
        .offset(x: offset.width, y: offset.height * 0.15)
        .rotationEffect(.degrees(Double(offset.width / 25)))
        .gesture(swipeGesture)
    }

    // MARK: - Photo Section

    private var photoSection: some View {
        GeometryReader { geo in
            ZStack {
                // Gradient avatar placeholder
                LinearGradient(
                    colors: profile.gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                // Large initial
                Text(String(profile.name.prefix(1)))
                    .font(.system(size: 120, weight: .bold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.3))
                    .offset(y: -40)

                // Bottom gradient for text readability
                VStack {
                    Spacer()
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.7)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: geo.size.height * 0.5)
                }
            }
        }
        .aspectRatio(0.68, contentMode: .fit)
    }

    // MARK: - Info Overlay

    private var infoOverlay: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            // Name + Age + Verified
            HStack(alignment: .firstTextBaseline, spacing: PMLayout.spacingSM) {
                Text(profile.name)
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text("\(profile.age)")
                    .font(.system(size: 24, weight: .regular, design: .rounded))
                    .foregroundStyle(.white.opacity(0.85))

                if profile.isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.white)
                        .font(.system(size: 20))
                }

                Spacer()
            }

            // Distance + City
            HStack(spacing: PMLayout.spacingXS) {
                Image(systemName: "location.fill")
                    .font(.system(size: 12))
                Text("\(profile.distance) km away")
                    .font(PMFont.subheadline())
            }
            .foregroundStyle(.white.opacity(0.8))

            // Badges
            HStack(spacing: PMLayout.spacingSM) {
                badgePill(text: profile.religion, color: PMColors.accent)
                badgePill(text: profile.region, color: PMColors.primary)
            }

            // First prompt
            if let firstPrompt = profile.prompts.first {
                VStack(alignment: .leading, spacing: 4) {
                    Text(firstPrompt.question)
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.6))
                        .textCase(.uppercase)
                        .tracking(0.5)

                    Text(firstPrompt.answer)
                        .font(PMFont.subheadline())
                        .foregroundStyle(.white.opacity(0.9))
                        .lineLimit(2)
                }
                .padding(.top, 4)
            }
        }
        .padding(PMLayout.spacingLG)
        .padding(.bottom, PMLayout.spacingSM)
    }

    // MARK: - Stamp Overlays

    private var stampOverlays: some View {
        ZStack {
            // LIKE stamp (right swipe)
            Text("LIKE")
                .font(.system(size: 48, weight: .black, design: .rounded))
                .foregroundStyle(PMColors.swipeLike)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(PMColors.swipeLike, lineWidth: 4)
                )
                .rotationEffect(.degrees(-20))
                .opacity(Double(max(0, swipeProgress)))
                .offset(x: -60, y: -200)

            // NOPE stamp (left swipe)
            Text("NOPE")
                .font(.system(size: 48, weight: .black, design: .rounded))
                .foregroundStyle(PMColors.swipeNope)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(PMColors.swipeNope, lineWidth: 4)
                )
                .rotationEffect(.degrees(20))
                .opacity(Double(max(0, -swipeProgress)))
                .offset(x: 60, y: -200)
        }
    }

    // MARK: - Badge Pill

    private func badgePill(text: String, color: Color) -> some View {
        Text(text)
            .font(.system(size: 12, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Capsule().fill(color.opacity(0.85)))
    }

    // MARK: - Swipe Gesture

    private var swipeGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                offset = value.translation
            }
            .onEnded { value in
                let velocity = value.predictedEndTranslation.width
                let threshold: CGFloat = 100

                if velocity > threshold || offset.width > threshold {
                    // Swipe right — LIKE
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                        offset = CGSize(width: 500, height: offset.height)
                    }
                    hapticFeedback(.medium)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        onSwipe(.right)
                    }
                } else if velocity < -threshold || offset.width < -threshold {
                    // Swipe left — NOPE
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                        offset = CGSize(width: -500, height: offset.height)
                    }
                    hapticFeedback(.light)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        onSwipe(.left)
                    }
                } else {
                    // Snap back
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                        offset = .zero
                    }
                }
            }
    }

    private func hapticFeedback(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}

#Preview {
    ZStack {
        PMColors.background.ignoresSafeArea()
        SwipeCardView(profile: MockProfiles.datingProfiles[0]) { _ in }
            .padding(PMLayout.screenPadding)
    }
}
