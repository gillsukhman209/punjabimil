//
//  MatchesPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct MatchesPlaceholderView: View {
    @State private var selectedSegment = 0
    private let segments = ["Date Matches", "Friend Matches"]

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                VStack(spacing: PMLayout.spacingMD) {
                    // Segment Toggle
                    segmentPicker
                        .padding(.horizontal, PMLayout.screenPadding)

                    // Likes Section (Blurred)
                    likesSection
                        .padding(.horizontal, PMLayout.screenPadding)

                    // Matches Grid
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: PMLayout.spacingMD) {
                            Text("Matches")
                                .font(PMFont.title3())
                                .foregroundStyle(PMColors.textPrimary)
                                .padding(.horizontal, PMLayout.screenPadding)

                            matchesGrid
                                .padding(.horizontal, PMLayout.screenPadding)
                        }
                    }
                }
                .padding(.top, PMLayout.spacingSM)
            }
            .navigationTitle("Matches")
            .navigationBarTitleDisplayMode(.large)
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
                } label: {
                    Text(title)
                        .font(PMFont.subheadline())
                        .foregroundStyle(selectedSegment == index ? .white : PMColors.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 38)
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

                PMBadge(text: "3 New", style: .religion)
            }

            HStack(spacing: PMLayout.spacingSM) {
                ForEach(0..<3, id: \.self) { _ in
                    blurredLikeAvatar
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
                    .fill(.ultraThinMaterial.opacity(0.7))
            )
            .overlay(
                VStack(spacing: PMLayout.spacingSM) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(PMColors.primary)

                    Text("Upgrade to see who likes you")
                        .font(PMFont.subheadline())
                        .foregroundStyle(PMColors.textPrimary)
                }
            )
        }
    }

    private var blurredLikeAvatar: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [PMColors.primary.opacity(0.3), PMColors.accent.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 64, height: 64)
            .overlay(
                Image(systemName: "person.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(.white.opacity(0.5))
            )
            .blur(radius: 6)
    }

    // MARK: - Matches Grid

    private var matchesGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: PMLayout.spacingSM),
            GridItem(.flexible(), spacing: PMLayout.spacingSM)
        ], spacing: PMLayout.spacingSM) {
            ForEach(mockMatches, id: \.name) { match in
                matchCard(match)
            }
        }
    }

    private func matchCard(_ match: MockMatch) -> some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [PMColors.surface, PMColors.surface.opacity(0.6)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: 180)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(PMColors.textTertiary.opacity(0.4))
                    )

                // Online indicator
                if match.isOnline {
                    Circle()
                        .fill(PMColors.online)
                        .frame(width: 12, height: 12)
                        .overlay(Circle().stroke(.white, lineWidth: 2))
                        .offset(x: 12, y: -8)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("\(match.name), \(match.age)")
                    .font(PMFont.headline())
                    .foregroundStyle(PMColors.textPrimary)
                    .lineLimit(1)

                Text(match.subtitle)
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.textSecondary)
                    .lineLimit(1)
            }
            .padding(.horizontal, PMLayout.spacingSM)
            .padding(.bottom, PMLayout.spacingSM)
        }
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                .fill(PMColors.card)
                .pmShadow(PMShadow.subtle)
        )
    }

    // MARK: - Mock Data

    private struct MockMatch {
        let name: String
        let age: Int
        let subtitle: String
        let isOnline: Bool
    }

    private let mockMatches: [MockMatch] = [
        .init(name: "Simran", age: 24, subtitle: "Matched today", isOnline: true),
        .init(name: "Jas", age: 27, subtitle: "Matched yesterday", isOnline: false),
        .init(name: "Preet", age: 25, subtitle: "Matched 2d ago", isOnline: true),
        .init(name: "Nav", age: 23, subtitle: "Matched 3d ago", isOnline: false),
    ]
}

#Preview {
    MatchesPlaceholderView()
        .environment(AppState())
}
