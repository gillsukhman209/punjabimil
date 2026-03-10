//
//  ChatPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct ChatPlaceholderView: View {
    var body: some View {
        ZStack {
            PMColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Mock messages
                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingSM) {
                        dateSeparator("Today")

                        chatBubble(
                            message: "Hey! I saw you're into Punjabi cuisine too",
                            isSent: false,
                            time: "2:30 PM"
                        )
                        chatBubble(
                            message: "Yes! I'm always looking for good paratha spots. Any recs?",
                            isSent: true,
                            time: "2:32 PM"
                        )
                        chatBubble(
                            message: "There's this amazing place on Gerrard St, you have to try their aloo paratha",
                            isSent: false,
                            time: "2:33 PM"
                        )
                        chatBubble(
                            message: "That sounds amazing, let's go sometime!",
                            isSent: true,
                            time: "2:35 PM"
                        )
                    }
                    .padding(.horizontal, PMLayout.screenPadding)
                    .padding(.top, PMLayout.spacingMD)
                }

                // Input bar
                chatInputBar
            }
        }
        .navigationTitle("Simran K.")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Date Separator

    private func dateSeparator(_ text: String) -> some View {
        Text(text)
            .font(PMFont.caption())
            .foregroundStyle(PMColors.textTertiary)
            .padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(PMColors.surface)
            )
            .padding(.vertical, PMLayout.spacingSM)
    }

    // MARK: - Chat Bubble

    private func chatBubble(message: String, isSent: Bool, time: String) -> some View {
        HStack {
            if isSent { Spacer(minLength: 60) }

            VStack(alignment: isSent ? .trailing : .leading, spacing: 4) {
                Text(message)
                    .font(PMFont.body())
                    .foregroundStyle(isSent ? .white : PMColors.textPrimary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(isSent ? AnyShapeStyle(PMColors.primaryGradient) : AnyShapeStyle(PMColors.receivedBubble))
                    )

                Text(time)
                    .font(.system(size: 11))
                    .foregroundStyle(PMColors.textTertiary)
                    .padding(.horizontal, 4)
            }

            if !isSent { Spacer(minLength: 60) }
        }
    }

    // MARK: - Input Bar

    private var chatInputBar: some View {
        HStack(spacing: PMLayout.spacingSM) {
            Button {
                // Attach
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(PMColors.textTertiary)
            }

            HStack {
                TextField("Type a message...", text: .constant(""))
                    .font(PMFont.body())
                    .foregroundStyle(PMColors.textPrimary)
            }
            .padding(.horizontal, 16)
            .frame(height: 40)
            .background(
                Capsule()
                    .fill(PMColors.surface)
            )

            Button {
                // Send
            } label: {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(PMColors.primary)
            }
        }
        .padding(.horizontal, PMLayout.screenPadding)
        .padding(.vertical, PMLayout.spacingSM)
        .background(
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea(edges: .bottom)
        )
    }
}

#Preview {
    NavigationStack {
        ChatPlaceholderView()
    }
    .environment(AppState())
}
