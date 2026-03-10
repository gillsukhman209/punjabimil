//
//  ChatView.swift
//  PunjabiMil
//

import SwiftUI

struct ChatView: View {
    let profile: UserProfile
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = []
    @State private var showTypingIndicator = false
    @Environment(\.dismiss) private var dismiss

    private let autoReplies = [
        "Haha that's so true! Where are you from originally?",
        "No way! I was just thinking the same thing",
        "We should definitely check that out together sometime",
        "My mom would love you already lol",
        "That's actually really cool, tell me more!",
        "Okay but have you tried the one on Gerrard St? Life changing",
        "I'm literally craving paratha now because of you",
        "Wait you like that too?? We're definitely vibing",
        "That's a great question... honestly I think so!",
        "Hahaha stop, you're too funny",
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Messages
            ScrollViewReader { proxy in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingSM) {
                        // Match date
                        dateSeparator("You matched today!")

                        ForEach(messages) { message in
                            chatBubble(message)
                                .id(message.id)
                                .transition(.asymmetric(
                                    insertion: .move(edge: .bottom).combined(with: .opacity),
                                    removal: .opacity
                                ))
                        }

                        if showTypingIndicator {
                            typingIndicator
                                .transition(.opacity.combined(with: .scale(scale: 0.8)))
                        }
                    }
                    .padding(.horizontal, PMLayout.screenPadding)
                    .padding(.top, PMLayout.spacingMD)
                    .padding(.bottom, PMLayout.spacingSM)
                }
                .onChange(of: messages.count) {
                    withAnimation {
                        proxy.scrollTo(messages.last?.id, anchor: .bottom)
                    }
                }
            }

            // Input bar
            chatInputBar
        }
        .background(PMColors.background)
        .navigationTitle(profile.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: PMLayout.spacingSM) {
                    Circle()
                        .fill(
                            LinearGradient(colors: profile.gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 32, height: 32)
                        .overlay(
                            Text(String(profile.name.prefix(1)))
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(.white.opacity(0.7))
                        )

                    VStack(alignment: .leading, spacing: 1) {
                        Text(profile.name)
                            .font(PMFont.headline())
                            .foregroundStyle(PMColors.textPrimary)

                        if profile.isOnline {
                            Text("Active now")
                                .font(.system(size: 11))
                                .foregroundStyle(PMColors.online)
                        }
                    }
                }
            }
        }
        .onAppear {
            loadInitialMessages()
        }
    }

    // MARK: - Date Separator

    private func dateSeparator(_ text: String) -> some View {
        HStack {
            Rectangle().fill(PMColors.surface).frame(height: 1)
            Text(text)
                .font(PMFont.caption())
                .foregroundStyle(PMColors.textTertiary)
                .fixedSize()
            Rectangle().fill(PMColors.surface).frame(height: 1)
        }
        .padding(.vertical, PMLayout.spacingSM)
    }

    // MARK: - Chat Bubble

    private func chatBubble(_ message: ChatMessage) -> some View {
        HStack {
            if message.isSent { Spacer(minLength: 60) }

            VStack(alignment: message.isSent ? .trailing : .leading, spacing: 4) {
                Text(message.text)
                    .font(PMFont.body())
                    .foregroundStyle(message.isSent ? .white : PMColors.textPrimary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        message.isSent
                            ? AnyShapeStyle(PMColors.primaryGradient)
                            : AnyShapeStyle(PMColors.receivedBubble)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                HStack(spacing: 4) {
                    Text(message.time)
                        .font(.system(size: 11))
                        .foregroundStyle(PMColors.textTertiary)

                    if message.isSent {
                        Image(systemName: "checkmark")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(PMColors.primary)
                    }
                }
                .padding(.horizontal, 4)
            }

            if !message.isSent { Spacer(minLength: 60) }
        }
    }

    // MARK: - Typing Indicator

    private var typingIndicator: some View {
        HStack {
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { i in
                    TypingDot(delay: Double(i) * 0.2)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(PMColors.receivedBubble)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

            Spacer()
        }
    }

    // MARK: - Input Bar

    private var chatInputBar: some View {
        HStack(spacing: PMLayout.spacingSM) {
            Button {
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(PMColors.textTertiary)
            }

            HStack {
                TextField("Type a message...", text: $messageText)
                    .font(PMFont.body())
                    .foregroundStyle(PMColors.textPrimary)
                    .onSubmit {
                        sendMessage()
                    }
            }
            .padding(.horizontal, 16)
            .frame(height: 40)
            .background(
                Capsule()
                    .fill(PMColors.surface)
            )

            Button {
                sendMessage()
            } label: {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(messageText.isEmpty ? PMColors.textTertiary : PMColors.primary)
            }
            .disabled(messageText.isEmpty)
        }
        .padding(.horizontal, PMLayout.screenPadding)
        .padding(.vertical, PMLayout.spacingSM)
        .background(
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    // MARK: - Logic

    private func loadInitialMessages() {
        messages = [
            ChatMessage(text: "Hey \(profile.name)! Love your bio", isSent: true, time: "2:30 PM"),
        ]

        // Auto reply after 1.5s
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showTypingIndicator = true
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation {
                showTypingIndicator = false
                messages.append(
                    ChatMessage(text: "Heyy! Thanks, yours is great too! Where in Toronto are you?", isSent: false, time: "2:31 PM")
                )
            }
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }

    private func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        let timeString = formatter.string(from: Date())

        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            messages.append(ChatMessage(text: messageText, isSent: true, time: timeString))
        }
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        messageText = ""

        // Auto reply
        let replyDelay = Double.random(in: 1.5...3.0)

        DispatchQueue.main.asyncAfter(deadline: .now() + replyDelay * 0.4) {
            withAnimation {
                showTypingIndicator = true
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + replyDelay) {
            let reply = autoReplies.randomElement()!
            let replyTime = formatter.string(from: Date())

            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                showTypingIndicator = false
                messages.append(ChatMessage(text: reply, isSent: false, time: replyTime))
            }
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }
}

// MARK: - Models

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isSent: Bool
    let time: String
}

// MARK: - Typing Dot Animation

struct TypingDot: View {
    let delay: Double
    @State private var animate = false

    var body: some View {
        Circle()
            .fill(PMColors.textTertiary)
            .frame(width: 8, height: 8)
            .offset(y: animate ? -4 : 4)
            .animation(
                .easeInOut(duration: 0.5)
                    .repeatForever(autoreverses: true)
                    .delay(delay),
                value: animate
            )
            .onAppear {
                animate = true
            }
    }
}

#Preview {
    NavigationStack {
        ChatView(profile: MockProfiles.datingProfiles[0])
    }
    .environment(AppState())
}
