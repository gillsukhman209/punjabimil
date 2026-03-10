//
//  DiscoverView.swift
//  PunjabiMil
//

import SwiftUI

struct DiscoverView: View {
    @Environment(AppState.self) private var appState
    @State private var currentMode = 0
    @State private var datingDeck: [UserProfile] = MockProfiles.datingProfiles.shuffled()
    @State private var friendsDeck: [UserProfile] = MockProfiles.friendsProfiles.shuffled()
    @State private var showMatchAnimation = false
    @State private var matchedProfile: UserProfile?
    @State private var actionButtonScale: [Int: CGFloat] = [:]
    @State private var showFullProfile = false
    @State private var selectedProfile: UserProfile?

    private let modes = ["Date", "Friends"]

    private var currentDeck: [UserProfile] {
        currentMode == 0 ? datingDeck : friendsDeck
    }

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

                // Card Stack
                ZStack {
                    if currentDeck.isEmpty {
                        emptyState
                    } else {
                        cardStack
                    }
                }
                .frame(maxHeight: .infinity)
                .padding(.top, PMLayout.spacingSM)

                // Action Buttons
                if !currentDeck.isEmpty {
                    actionButtons
                        .padding(.bottom, PMLayout.spacingMD)
                }
            }

            // Match Animation Overlay
            if showMatchAnimation, let matched = matchedProfile {
                MatchAnimationView(
                    matchedProfile: matched,
                    onSendMessage: {
                        showMatchAnimation = false
                    },
                    onKeepSwiping: {
                        showMatchAnimation = false
                    }
                )
                .transition(.opacity.combined(with: .scale(scale: 0.8)))
                .zIndex(100)
            }
        }
        .sheet(item: $selectedProfile) { profile in
            FullProfileView(profile: profile)
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Discover")
                    .font(PMFont.largeTitle())
                    .foregroundStyle(PMColors.textPrimary)

                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.system(size: 11))
                    Text("Toronto, ON")
                        .font(PMFont.subheadline())
                }
                .foregroundStyle(PMColors.textSecondary)
            }

            Spacer()

            // Filter button
            Button {
                haptic(.light)
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(PMColors.textPrimary)
                    .frame(width: 48, height: 48)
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
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        currentMode = index
                    }
                    haptic(.light)
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: index == 0 ? "heart.fill" : "person.2.fill")
                            .font(.system(size: 13))
                        Text(mode)
                            .font(PMFont.headline())
                    }
                    .foregroundStyle(currentMode == index ? .white : PMColors.textSecondary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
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
            ForEach(Array(currentDeck.suffix(3).enumerated()), id: \.element.id) { index, profile in
                let reverseIndex = min(2, currentDeck.count - 1) - index
                let isTop = reverseIndex == 0

                SwipeCardView(profile: profile) { direction in
                    handleSwipe(direction: direction, profile: profile)
                }
                .scaleEffect(1 - CGFloat(reverseIndex) * 0.04)
                .offset(y: CGFloat(reverseIndex) * 12)
                .allowsHitTesting(isTop)
                .onTapGesture {
                    if isTop {
                        selectedProfile = profile
                    }
                }
            }
        }
        .padding(.horizontal, PMLayout.screenPadding)
    }

    // MARK: - Action Buttons

    private var actionButtons: some View {
        HStack(spacing: PMLayout.spacingXL) {
            // Nope
            actionButton(icon: "xmark", color: PMColors.swipeNope, size: 58, id: 0) {
                if let top = currentDeck.last {
                    handleSwipe(direction: .left, profile: top)
                }
            }

            // Super Like
            actionButton(icon: "star.fill", color: PMColors.swipeSuperLike, size: 46, id: 1) {
                if let top = currentDeck.last {
                    handleSwipe(direction: .right, profile: top)
                }
            }

            // Like
            actionButton(icon: "heart.fill", color: PMColors.swipeLike, size: 58, id: 2) {
                if let top = currentDeck.last {
                    handleSwipe(direction: .right, profile: top)
                }
            }
        }
    }

    private func actionButton(icon: String, color: Color, size: CGFloat, id: Int, action: @escaping () -> Void) -> some View {
        Button {
            // Bounce animation
            withAnimation(.spring(response: 0.2, dampingFraction: 0.5)) {
                actionButtonScale[id] = 0.8
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                    actionButtonScale[id] = 1.0
                }
            }
            haptic(.medium)
            action()
        } label: {
            Image(systemName: icon)
                .font(.system(size: size * 0.35, weight: .bold))
                .foregroundStyle(color)
                .frame(width: size, height: size)
                .background(
                    Circle()
                        .fill(.white)
                        .shadow(color: color.opacity(0.25), radius: 12, y: 6)
                )
                .scaleEffect(actionButtonScale[id] ?? 1.0)
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: PMLayout.spacingMD) {
            ZStack {
                Circle()
                    .fill(PMColors.primary.opacity(0.1))
                    .frame(width: 100, height: 100)

                Image(systemName: currentMode == 0 ? "heart.slash" : "person.2.slash")
                    .font(.system(size: 40))
                    .foregroundStyle(PMColors.primary)
            }

            Text("No more profiles!")
                .font(PMFont.title2())
                .foregroundStyle(PMColors.textPrimary)

            Text("Check back later for new \(currentMode == 0 ? "matches" : "friends")")
                .font(PMFont.callout())
                .foregroundStyle(PMColors.textSecondary)

            Button("Refresh") {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    if currentMode == 0 {
                        datingDeck = MockProfiles.datingProfiles.shuffled()
                    } else {
                        friendsDeck = MockProfiles.friendsProfiles.shuffled()
                    }
                }
                haptic(.medium)
            }
            .buttonStyle(PMPrimaryButtonStyle(isFullWidth: false))
            .padding(.top, PMLayout.spacingSM)
        }
    }

    // MARK: - Swipe Handler

    private func handleSwipe(direction: SwipeCardView.SwipeDirection, profile: UserProfile) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            if currentMode == 0 {
                datingDeck.removeAll { $0.id == profile.id }
            } else {
                friendsDeck.removeAll { $0.id == profile.id }
            }
        }

        // Trigger match ~30% of the time on right swipes
        if direction == .right && Int.random(in: 0...2) == 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                matchedProfile = profile
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    showMatchAnimation = true
                }
            }
        }
    }

    private func haptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}

#Preview {
    DiscoverView()
        .environment(AppState())
}
