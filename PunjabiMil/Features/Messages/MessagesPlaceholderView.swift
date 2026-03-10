//
//  MessagesPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct MessagesPlaceholderView: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Search Bar
                    searchBar
                        .padding(.horizontal, PMLayout.screenPadding)
                        .padding(.vertical, PMLayout.spacingSM)

                    // New Matches Carousel
                    newMatchesCarousel

                    // Divider
                    Rectangle()
                        .fill(PMColors.surface)
                        .frame(height: 1)
                        .padding(.top, PMLayout.spacingMD)

                    // Messages List
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 0) {
                            ForEach(mockConversations, id: \.name) { convo in
                                conversationRow(convo)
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
            RoundedRectangle(cornerRadius: PMLayout.cornerRadiusPill, style: .continuous)
                .fill(PMColors.surface)
        )
    }

    // MARK: - New Matches Carousel

    private var newMatchesCarousel: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text("New Matches")
                .font(PMFont.headline())
                .foregroundStyle(PMColors.textPrimary)
                .padding(.horizontal, PMLayout.screenPadding)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: PMLayout.spacingSM) {
                    ForEach(["Amanpreet", "Gurleen", "Jaskaran", "Harman"], id: \.self) { name in
                        newMatchBubble(name: name)
                    }
                }
                .padding(.horizontal, PMLayout.screenPadding)
            }
        }
    }

    private func newMatchBubble(name: String) -> some View {
        VStack(spacing: PMLayout.spacingXS) {
            ZStack {
                Circle()
                    .stroke(PMColors.primaryGradient, lineWidth: 2.5)
                    .frame(width: 68, height: 68)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [PMColors.surface, PMColors.surface.opacity(0.7)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(PMColors.textTertiary.opacity(0.5))
                    )
            }

            Text(name.prefix(8))
                .font(PMFont.caption())
                .foregroundStyle(PMColors.textPrimary)
                .lineLimit(1)
        }
    }

    // MARK: - Conversation Row

    private func conversationRow(_ convo: MockConversation) -> some View {
        HStack(spacing: PMLayout.spacingSM) {
            // Avatar
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [PMColors.surface, PMColors.surface.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: PMLayout.avatarMedium, height: PMLayout.avatarMedium)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(PMColors.textTertiary.opacity(0.5))
                    )

                if convo.isOnline {
                    Circle()
                        .fill(PMColors.online)
                        .frame(width: 14, height: 14)
                        .overlay(Circle().stroke(PMColors.background, lineWidth: 2.5))
                }
            }

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(convo.name)
                        .font(PMFont.headline())
                        .foregroundStyle(PMColors.textPrimary)

                    Spacer()

                    Text(convo.time)
                        .font(PMFont.caption())
                        .foregroundStyle(convo.unreadCount > 0 ? PMColors.primary : PMColors.textTertiary)
                }

                HStack {
                    Text(convo.lastMessage)
                        .font(PMFont.subheadline())
                        .foregroundStyle(PMColors.textSecondary)
                        .lineLimit(1)

                    Spacer()

                    if convo.unreadCount > 0 {
                        Text("\(convo.unreadCount)")
                            .font(PMFont.caption())
                            .foregroundStyle(.white)
                            .frame(width: 22, height: 22)
                            .background(Circle().fill(PMColors.primary))
                    }
                }
            }
        }
        .padding(.horizontal, PMLayout.screenPadding)
        .padding(.vertical, 14)
    }

    // MARK: - Mock Data

    private struct MockConversation {
        let name: String
        let lastMessage: String
        let time: String
        let unreadCount: Int
        let isOnline: Bool
    }

    private let mockConversations: [MockConversation] = [
        .init(name: "Simran K.", lastMessage: "Haha that's hilarious! We should...", time: "2m", unreadCount: 2, isOnline: true),
        .init(name: "Jas M.", lastMessage: "See you at the gurdwara event!", time: "1h", unreadCount: 1, isOnline: true),
        .init(name: "Preet S.", lastMessage: "That paratha spot was amazing", time: "3h", unreadCount: 0, isOnline: false),
        .init(name: "Nav G.", lastMessage: "Let's plan something this weekend", time: "1d", unreadCount: 0, isOnline: false),
        .init(name: "Harman B.", lastMessage: "Thanks for the playlist recs!", time: "2d", unreadCount: 0, isOnline: false),
    ]
}

#Preview {
    MessagesPlaceholderView()
        .environment(AppState())
}
