//
//  MatchAnimationView.swift
//  PunjabiMil
//

import SwiftUI

struct MatchAnimationView: View {
    let matchedProfile: UserProfile
    let onSendMessage: () -> Void
    let onKeepSwiping: () -> Void

    @State private var showTitle = false
    @State private var showPhotos = false
    @State private var showButtons = false
    @State private var pulseScale: CGFloat = 1.0
    @State private var confettiParticles: [ConfettiParticle] = []
    @State private var backgroundOpacity: Double = 0

    var body: some View {
        ZStack {
            // Dark background
            Color.black.opacity(backgroundOpacity * 0.85)
                .ignoresSafeArea()
                .onTapGesture { }

            // Confetti
            ForEach(confettiParticles) { particle in
                Circle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size)
                    .position(particle.position)
                    .opacity(particle.opacity)
            }

            // Pulse ring
            Circle()
                .stroke(PMColors.primary.opacity(0.2), lineWidth: 2)
                .frame(width: 250, height: 250)
                .scaleEffect(pulseScale)
                .opacity(showPhotos ? 0.5 : 0)

            VStack(spacing: PMLayout.spacingXL) {
                Spacer()

                // "It's a Match!" title
                if showTitle {
                    VStack(spacing: PMLayout.spacingSM) {
                        Text("It's a Match!")
                            .font(.system(size: 38, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(hex: "FFD700"), PMColors.primary],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        Text("You and \(matchedProfile.name) liked each other")
                            .font(PMFont.callout())
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    .transition(.scale(scale: 0.5).combined(with: .opacity))
                }

                // Profile photos
                if showPhotos {
                    HStack(spacing: -20) {
                        // Your photo
                        matchCircle(
                            content: AnyView(
                                Circle()
                                    .fill(LinearGradient(colors: [PMColors.primary, Color(hex: "F2870E")], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay(
                                        Text("Y")
                                            .font(.system(size: 48, weight: .bold, design: .rounded))
                                            .foregroundStyle(.white.opacity(0.5))
                                    )
                            ),
                            shadowColor: PMColors.primary
                        )

                        // Their photo
                        matchCircle(
                            content: AnyView(
                                ProfilePhotoView(profile: matchedProfile, size: .match)
                                    .clipShape(Circle())
                            ),
                            shadowColor: matchedProfile.gradientColors[0]
                        )
                    }
                    .transition(.scale(scale: 0.3).combined(with: .opacity))
                }

                Spacer()

                // Buttons
                if showButtons {
                    VStack(spacing: PMLayout.spacingSM) {
                        Button("Send a Message") {
                            haptic(.medium)
                            onSendMessage()
                        }
                        .buttonStyle(PMPrimaryButtonStyle())

                        Button("Keep Swiping") {
                            onKeepSwiping()
                        }
                        .buttonStyle(PMGhostButtonStyle())
                        .foregroundStyle(.white.opacity(0.7))
                    }
                    .padding(.horizontal, PMLayout.screenPadding)
                    .padding(.bottom, PMLayout.spacingXXL)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .onAppear {
            startAnimation()
        }
    }

    private func matchCircle(content: AnyView, shadowColor: Color) -> some View {
        ZStack {
            Circle()
                .stroke(
                    LinearGradient(colors: [Color(hex: "FFD700"), PMColors.primary], startPoint: .topLeading, endPoint: .bottomTrailing),
                    lineWidth: 3
                )
                .frame(width: 130, height: 130)

            content
                .frame(width: 120, height: 120)
                .clipShape(Circle())
                .shadow(color: shadowColor.opacity(0.5), radius: 20, y: 8)
        }
    }

    private func startAnimation() {
        // Background fade
        withAnimation(.easeIn(duration: 0.3)) {
            backgroundOpacity = 1
        }

        // Haptic
        haptic(.heavy)

        // Title
        withAnimation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.2)) {
            showTitle = true
        }

        // Photos
        withAnimation(.spring(response: 0.6, dampingFraction: 0.65).delay(0.5)) {
            showPhotos = true
        }

        // Pulse
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true).delay(0.5)) {
            pulseScale = 1.3
        }

        // Buttons
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.9)) {
            showButtons = true
        }

        // Confetti burst
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            spawnConfetti()
        }
    }

    private func spawnConfetti() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        let colors: [Color] = [PMColors.primary, PMColors.accent, Color(hex: "FFD700"), .white, PMColors.swipeLike]

        for i in 0..<40 {
            let particle = ConfettiParticle(
                id: i,
                color: colors.randomElement()!,
                size: CGFloat.random(in: 4...10),
                position: CGPoint(x: screenWidth / 2, y: screenHeight / 2),
                opacity: 1
            )
            confettiParticles.append(particle)

            // Animate each particle outward
            let endX = CGFloat.random(in: 20...(screenWidth - 20))
            let endY = CGFloat.random(in: 100...(screenHeight - 200))
            let delay = Double.random(in: 0...0.3)

            withAnimation(.easeOut(duration: 1.0).delay(delay)) {
                if let index = confettiParticles.firstIndex(where: { $0.id == i }) {
                    confettiParticles[index].position = CGPoint(x: endX, y: endY)
                }
            }

            // Fade out
            withAnimation(.easeIn(duration: 0.5).delay(delay + 0.8)) {
                if let index = confettiParticles.firstIndex(where: { $0.id == i }) {
                    confettiParticles[index].opacity = 0
                }
            }
        }
    }

    private func haptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}

struct ConfettiParticle: Identifiable {
    let id: Int
    let color: Color
    let size: CGFloat
    var position: CGPoint
    var opacity: Double
}

#Preview {
    MatchAnimationView(
        matchedProfile: MockProfiles.datingProfiles[0],
        onSendMessage: {},
        onKeepSwiping: {}
    )
}
