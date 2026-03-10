//
//  DiscoverPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct DiscoverPlaceholderView: View {
    @State private var currentMode = 0
    @State private var cardOffset: CGFloat = 0
    @State private var cardRotation: Double = 0
    @State private var showCards = false

    private let modes = ["Date", "Friends"]

    var body: some View {
        ZStack {
            PMColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                header
                    .padding(.horizontal, PMLayout.screenPadding)
                    .padding(.top, PMLayout.spacingSM)

                // Mode Toggle
                modeToggle
                    .padding(.top, PMLayout.spacingMD)

                Spacer()

                // Mock Card Stack
                cardStack

                Spacer()

                // Action Buttons
                actionButtons
                    .padding(.bottom, PMLayout.spacingLG)
            }
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Discover")
                    .font(PMFont.largeTitle())
                    .foregroundStyle(PMColors.textPrimary)

                Text("Toronto, ON")
                    .font(PMFont.subheadline())
                    .foregroundStyle(PMColors.textSecondary)
            }

            Spacer()

            Button {
                // Filters
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(PMColors.textPrimary)
                    .frame(width: 44, height: 44)
                    .background(
                        Circle()
                            .fill(PMColors.card)
                            .pmShadow(PMShadow.subtle)
                    )
            }
        }
    }

    // MARK: - Mode Toggle

    private var modeToggle: some View {
        HStack(spacing: 0) {
            ForEach(Array(modes.enumerated()), id: \.offset) { index, mode in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        currentMode = index
                    }
                } label: {
                    Text(mode)
                        .font(PMFont.headline())
                        .foregroundStyle(currentMode == index ? .white : PMColors.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(
                            Capsule()
                                .fill(currentMode == index ? AnyShapeStyle(PMColors.primaryGradient) : AnyShapeStyle(Color.clear))
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(
            Capsule()
                .fill(PMColors.surface)
        )
        .padding(.horizontal, PMLayout.spacingXL)
    }

    // MARK: - Card Stack

    private var cardStack: some View {
        ZStack {
            // Background cards
            mockCard(name: "Preet K.", age: 26, opacity: 0.5, scale: 0.92, yOffset: 20)
            mockCard(name: "Simran G.", age: 24, opacity: 0.7, scale: 0.96, yOffset: 10)

            // Front card
            mockCard(name: "Harpreet S.", age: 25, opacity: 1, scale: 1, yOffset: 0)
                .offset(x: cardOffset)
                .rotationEffect(.degrees(cardRotation))
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            cardOffset = value.translation.width
                            cardRotation = Double(value.translation.width / 20)
                        }
                        .onEnded { value in
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                                cardOffset = 0
                                cardRotation = 0
                            }
                        }
                )
        }
        .padding(.horizontal, PMLayout.screenPadding)
    }

    private func mockCard(name: String, age: Int, opacity: Double, scale: CGFloat, yOffset: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Photo placeholder
            ZStack {
                RoundedRectangle(cornerRadius: PMLayout.cornerRadiusLarge, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [PMColors.surface, PMColors.surface.opacity(0.5)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                VStack(spacing: PMLayout.spacingSM) {
                    Image(systemName: "person.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(PMColors.textTertiary.opacity(0.5))

                    Text("Photo")
                        .font(PMFont.caption())
                        .foregroundStyle(PMColors.textTertiary)
                }
            }
            .frame(height: 380)
            .clipShape(RoundedRectangle(cornerRadius: PMLayout.cornerRadiusLarge, style: .continuous))

            // Info section
            VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
                HStack(alignment: .firstTextBaseline) {
                    Text(name)
                        .font(PMFont.title2())
                        .foregroundStyle(PMColors.textPrimary)

                    Text("\(age)")
                        .font(PMFont.title3())
                        .foregroundStyle(PMColors.textSecondary)

                    Spacer()

                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(PMColors.primary)
                        .font(.system(size: 20))
                }

                HStack(spacing: PMLayout.spacingSM) {
                    PMBadge(text: "Sikh", style: .religion)
                    PMBadge(text: "Diaspora", style: .region)
                }

                Text("\"Living my best life in the 6ix\"")
                    .font(PMFont.callout())
                    .foregroundStyle(PMColors.textSecondary)
                    .italic()
            }
            .padding(PMLayout.cardPadding)
        }
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadiusLarge, style: .continuous)
                .fill(PMColors.card)
                .shadow(
                    color: PMShadow.elevated.color,
                    radius: PMShadow.elevated.radius,
                    x: PMShadow.elevated.x,
                    y: PMShadow.elevated.y
                )
        )
        .opacity(opacity)
        .scaleEffect(scale)
        .offset(y: yOffset)
    }

    // MARK: - Action Buttons

    private var actionButtons: some View {
        HStack(spacing: PMLayout.spacingXL) {
            // Nope
            swipeButton(icon: "xmark", color: PMColors.swipeNope, size: 54)

            // Super Like
            swipeButton(icon: "star.fill", color: PMColors.swipeSuperLike, size: 44)

            // Like
            swipeButton(icon: "heart.fill", color: PMColors.swipeLike, size: 54)
        }
    }

    private func swipeButton(icon: String, color: Color, size: CGFloat) -> some View {
        Button {
            // Action
        } label: {
            Image(systemName: icon)
                .font(.system(size: size * 0.35, weight: .bold))
                .foregroundStyle(color)
                .frame(width: size, height: size)
                .background(
                    Circle()
                        .fill(.white)
                        .shadow(color: color.opacity(0.2), radius: 10, y: 4)
                )
        }
    }
}

#Preview {
    DiscoverPlaceholderView()
        .environment(AppState())
}
