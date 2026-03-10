//
//  OnboardingPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct OnboardingPlaceholderView: View {
    @Environment(AppState.self) private var appState
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var taglineOffset: CGFloat = 30
    @State private var taglineOpacity: Double = 0
    @State private var buttonOffset: CGFloat = 40
    @State private var buttonOpacity: Double = 0
    @State private var glowAnimation = false

    var body: some View {
        ZStack {
            // Animated background
            PMAnimatedBackground()

            // Decorative circles
            decorativeElements

            VStack(spacing: 0) {
                Spacer()

                // Logo area
                logoSection

                Spacer()

                // Tagline
                taglineSection

                Spacer()

                // CTA Button
                ctaSection

                Spacer()
                    .frame(height: PMLayout.spacingXXL)
            }
            .padding(.horizontal, PMLayout.screenPadding)
        }
        .onAppear {
            animateEntrance()
        }
    }

    // MARK: - Logo

    private var logoSection: some View {
        VStack(spacing: PMLayout.spacingMD) {
            ZStack {
                // Glow ring
                Circle()
                    .stroke(
                        PMColors.primaryGradient,
                        lineWidth: 3
                    )
                    .frame(width: 140, height: 140)
                    .blur(radius: glowAnimation ? 8 : 4)
                    .opacity(glowAnimation ? 0.6 : 0.3)

                Circle()
                    .fill(PMColors.warmGradient)
                    .frame(width: 120, height: 120)
                    .overlay(
                        Text("PM")
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                    )
                    .shadow(color: PMColors.primary.opacity(0.4), radius: 20, y: 10)
            }
            .scaleEffect(logoScale)
            .opacity(logoOpacity)

            Text("PunjabiMil")
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .foregroundStyle(PMColors.textPrimary)
                .scaleEffect(logoScale)
                .opacity(logoOpacity)
        }
    }

    // MARK: - Tagline

    private var taglineSection: some View {
        VStack(spacing: PMLayout.spacingSM) {
            Text("Where Punjabis Connect")
                .font(PMFont.title2())
                .foregroundStyle(PMColors.textPrimary)

            Text("Find your match. Make lifelong friends.\nBuilt for the Punjabi diaspora.")
                .font(PMFont.callout())
                .foregroundStyle(PMColors.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .offset(y: taglineOffset)
        .opacity(taglineOpacity)
    }

    // MARK: - CTA

    private var ctaSection: some View {
        VStack(spacing: PMLayout.spacingMD) {
            Button("Get Started") {
                appState.signIn(userId: "dev-user-001")
            }
            .buttonStyle(PMPrimaryButtonStyle())

            Button("Already have an account? Sign in") {
                appState.signIn(userId: "dev-user-001")
            }
            .buttonStyle(PMGhostButtonStyle())
        }
        .offset(y: buttonOffset)
        .opacity(buttonOpacity)
    }

    // MARK: - Decorative

    private var decorativeElements: some View {
        ZStack {
            Circle()
                .fill(PMColors.primary.opacity(0.05))
                .frame(width: 300, height: 300)
                .offset(x: -120, y: -280)
                .blur(radius: 2)

            Circle()
                .fill(PMColors.accent.opacity(0.05))
                .frame(width: 250, height: 250)
                .offset(x: 150, y: 350)
                .blur(radius: 2)

            Circle()
                .fill(PMColors.primary.opacity(0.03))
                .frame(width: 200, height: 200)
                .offset(x: 180, y: -150)
                .blur(radius: 2)
        }
    }

    // MARK: - Animations

    private func animateEntrance() {
        withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.1)) {
            logoScale = 1
            logoOpacity = 1
        }
        withAnimation(.spring(response: 0.7, dampingFraction: 0.8).delay(0.4)) {
            taglineOffset = 0
            taglineOpacity = 1
        }
        withAnimation(.spring(response: 0.7, dampingFraction: 0.8).delay(0.6)) {
            buttonOffset = 0
            buttonOpacity = 1
        }
        withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true).delay(1)) {
            glowAnimation = true
        }
    }
}

#Preview {
    OnboardingPlaceholderView()
        .environment(AppState())
}
