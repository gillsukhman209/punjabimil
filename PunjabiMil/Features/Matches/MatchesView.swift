//
//  MatchesView.swift
//  PunjabiMil
//

import SwiftUI

struct MatchesView: View {
    @State private var selectedSegment = 0
    @State private var animateIn = false
    private let segments = ["Date Matches", "Friend Matches"]

    // Pre-filled mock matches
    private let dateMatches: [UserProfile] = Array(MockProfiles.datingProfiles.prefix(6))
    private let friendMatches: [UserProfile] = Array(MockProfiles.friendsProfiles.prefix(3))

    private var currentMatches: [UserProfile] {
        selectedSegment == 0 ? dateMatches : friendMatches
    }

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingMD) {
                        // Segment Toggle
                        segmentPicker
                            .padding(.horizontal, PMLayout.screenPadding)

                        // Likes Section (Blurred / Premium)
                        likesSection
                            .padding(.horizontal, PMLayout.screenPadding)

                        // Matches Header
                        HStack {
                            Text("Matches")
                                .font(PMFont.title3())
                                .foregroundStyle(PMColors.textPrimary)

                            Spacer()

                            Text("\(currentMatches.count) people")
                                .font(PMFont.caption())
                                .foregroundStyle(PMColors.textTertiary)
                        }
                        .padding(.horizontal, PMLayout.screenPadding)

                        // Matches Grid
                        matchesGrid
                            .padding(.horizontal, PMLayout.screenPadding)
                    }
                    .padding(.top, PMLayout.spacingSM)
                    .padding(.bottom, PMLayout.spacingXXL)
                }
            }
            .navigationTitle("Matches")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.1)) {
                animateIn = true
            }
        }
    }

    // MARK: - Segment Picker

    private var segmentPicker: some View {
        HStack(spacing: 0) {
            ForEach(Array(segments.enumerated()), id: \.offset) { index, title in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                        selectedSegment = index
                    }
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                } label: {
                    Text(title)
                        .font(PMFont.subheadline())
                        .foregroundStyle(selectedSegment == index ? .white : PMColors.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(
                            Capsule()
                                .fill(selectedSegment == index ? AnyShapeStyle(PMColors.primaryGradient) : AnyShapeStyle(Color.clear))
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(Capsule().fill(PMColors.surface))
    }

    // MARK: - Likes Section

    private var likesSection: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            HStack {
                Text("Likes You")
                    .font(PMFont.title3())
                    .foregroundStyle(PMColors.textPrimary)

                Spacer()

                Text("5")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 28, height: 28)
                    .background(Circle().fill(PMColors.primaryGradient))
            }

            HStack(spacing: PMLayout.spacingSM) {
                ForEach(0..<3, id: \.self) { i in
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [PMColors.primary.opacity(0.4), PMColors.accent.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 64, height: 64)
                        .overlay(
                            Image(systemName: "person.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(.white.opacity(0.4))
                        )
                        .blur(radius: 8)
                }

                Spacer()
            }
            .padding(PMLayout.cardPadding)
            .background(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(PMColors.card)
                    .pmShadow(PMShadow.subtle)
            )
            .overlay(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial.opacity(0.6))
            )
            .overlay(
                HStack(spacing: PMLayout.spacingSM) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(Color(hex: "FFD700"))

                    Text("Upgrade to see")
                        .font(PMFont.headline())
                        .foregroundStyle(PMColors.textPrimary)
                }
            )
        }
    }

    // MARK: - Matches Grid

    private var matchesGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: PMLayout.spacingSM),
            GridItem(.flexible(), spacing: PMLayout.spacingSM)
        ], spacing: PMLayout.spacingSM) {
            ForEach(Array(currentMatches.enumerated()), id: \.element.id) { index, profile in
                matchCard(profile, index: index)
                    .opacity(animateIn ? 1 : 0)
                    .offset(y: animateIn ? 0 : 20)
                    .animation(
                        .spring(response: 0.5, dampingFraction: 0.8)
                            .delay(Double(index) * 0.08),
                        value: animateIn
                    )
            }
        }
    }

    private func matchCard(_ profile: UserProfile, index: Int) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                // Photo placeholder
                LinearGradient(
                    colors: profile.gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(height: 200)
                .overlay(
                    Text(String(profile.name.prefix(1)))
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.3))
                )
                .clipShape(
                    UnevenRoundedRectangle(
                        topLeadingRadius: PMLayout.cornerRadius,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: PMLayout.cornerRadius
                    )
                )

                // Online indicator
                if profile.isOnline {
                    Circle()
                        .fill(PMColors.online)
                        .frame(width: 14, height: 14)
                        .overlay(Circle().stroke(.white, lineWidth: 2.5))
                        .padding(10)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    Text("\(profile.name), \(profile.age)")
                        .font(PMFont.headline())
                        .foregroundStyle(PMColors.textPrimary)
                        .lineLimit(1)

                    if profile.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundStyle(PMColors.primary)
                    }
                }

                Text("\(profile.distance) km away")
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.textSecondary)
            }
            .padding(.horizontal, PMLayout.spacingSM)
            .padding(.vertical, PMLayout.spacingSM)
        }
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                .fill(PMColors.card)
                .pmShadow(PMShadow.subtle)
        )
    }
}

#Preview {
    MatchesView()
        .environment(AppState())
}
