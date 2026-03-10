//
//  MessagesView.swift
//  PunjabiMil
//

import SwiftUI

struct MessagesView: View {
    @State private var searchText = ""

    // Mock conversations from matched profiles
    private let newMatches = Array(MockProfiles.datingProfiles.prefix(5))
    private let conversations: [(profile: UserProfile, lastMessage: String, time: String, unread: Int)] = [
        (MockProfiles.datingProfiles[0], "Haha that's so true! We should hang out", "2m", 2),
        (MockProfiles.datingProfiles[2], "See you at the gurdwara event this weekend!", "1h", 1),
        (MockProfiles.datingProfiles[5], "That paratha spot was incredible", "3h", 0),
        (MockProfiles.datingProfiles[3], "Let's plan something for next week", "1d", 0),
        (MockProfiles.datingProfiles[7], "Thanks for the playlist recs!", "2d", 0),
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Search
                    searchBar
                        .padding(.horizontal, PMLayout.screenPadding)
                        .padding(.vertical, PMLayout.spacingSM)

                    // New Matches
                    newMatchesSection

                    // Divider
                    Rectangle()
                        .fill(PMColors.surface)
                        .frame(height: 1)
                        .padding(.top, PMLayout.spacingMD)

                    // Conversations
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 0) {
                            ForEach(Array(conversations.enumerated()), id: \.element.profile.id) { _, convo in
                                NavigationLink {
                                    ChatView(profile: convo.profile)
                                } label: {
                                    conversationRow(convo)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Search Bar

    private var searchBar: some View {
        HStack(spacing: PMLayout.spacingSM) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundStyle(PMColors.textTertiary)

            TextField("Search conversations...", text: $searchText)
                .font(PMFont.body())
                .foregroundStyle(PMColors.textPrimary)
        }
        .padding(.horizontal, PMLayout.spacingMD)
        .frame(height: 44)
        .background(
            Capsule()
                .fill(PMColors.surface)
        )
    }

    // MARK: - New Matches

    private var newMatchesSection: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text("New Matches")
                .font(PMFont.headline())
                .foregroundStyle(PMColors.textPrimary)
                .padding(.horizontal, PMLayout.screenPadding)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: PMLayout.spacingSM) {
                    ForEach(newMatches) { profile in
                        NavigationLink {
                            ChatView(profile: profile)
                        } label: {
                            newMatchBubble(profile: profile)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, PMLayout.screenPadding)
            }
        }
    }

    private func newMatchBubble(profile: UserProfile) -> some View {
        VStack(spacing: PMLayout.spacingXS) {
            ZStack {
                Circle()
                    .stroke(PMColors.primaryGradient, lineWidth: 2.5)
                    .frame(width: 68, height: 68)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: profile.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 60)
                    .overlay(
                        Text(String(profile.name.prefix(1)))
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                    )

                if profile.isOnline {
                    Circle()
                        .fill(PMColors.online)
                        .frame(width: 14, height: 14)
                        .overlay(Circle().stroke(.white, lineWidth: 2.5))
                        .offset(x: 22, y: 22)
                }
            }

            Text(profile.name)
                .font(PMFont.caption())
                .foregroundStyle(PMColors.textPrimary)
                .lineLimit(1)
        }
    }

    // MARK: - Conversation Row

    private func conversationRow(_ convo: (profile: UserProfile, lastMessage: String, time: String, unread: Int)) -> some View {
        HStack(spacing: PMLayout.spacingSM) {
            // Avatar
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: convo.profile.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: PMLayout.avatarMedium, height: PMLayout.avatarMedium)
                    .overlay(
                        Text(String(convo.profile.name.prefix(1)))
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                    )

                if convo.profile.isOnline {
                    Circle()
                        .fill(PMColors.online)
                        .frame(width: 14, height: 14)
                        .overlay(Circle().stroke(PMColors.background, lineWidth: 2.5))
                }
            }

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(convo.profile.name)
                        .font(PMFont.headline())
                        .foregroundStyle(PMColors.textPrimary)

                    if convo.profile.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundStyle(PMColors.primary)
                    }

                    Spacer()

                    Text(convo.time)
                        .font(PMFont.caption())
                        .foregroundStyle(convo.unread > 0 ? PMColors.primary : PMColors.textTertiary)
                }

                HStack {
                    Text(convo.lastMessage)
                        .font(PMFont.subheadline())
                        .foregroundStyle(PMColors.textSecondary)
                        .lineLimit(1)

                    Spacer()

                    if convo.unread > 0 {
                        Text("\(convo.unread)")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(width: 22, height: 22)
                            .background(Circle().fill(PMColors.primaryGradient))
                    }
                }
            }
        }
        .padding(.horizontal, PMLayout.screenPadding)
        .padding(.vertical, 14)
    }
}

#Preview {
    MessagesView()
        .environment(AppState())
}
