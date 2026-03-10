//
//  ProfilePlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct ProfilePlaceholderView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingLG) {
                        // Profile Header
                        profileHeader

                        // Completion Card
                        completionCard

                        // Photo Grid
                        photoGrid

                        // Prompts
                        promptsSection

                        // Settings
                        settingsSection

                        // Dev Sign Out
                        Button("Sign Out (Dev)") {
                            appState.signOut()
                        }
                        .buttonStyle(PMSecondaryButtonStyle())
                        .padding(.horizontal, PMLayout.screenPadding)
                        .padding(.bottom, PMLayout.spacingXXL)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Settings
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(PMColors.textSecondary)
                    }
                }
            }
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        VStack(spacing: PMLayout.spacingMD) {
            // Avatar
            ZStack {
                Circle()
                    .stroke(PMColors.primaryGradient, lineWidth: 3)
                    .frame(width: 110, height: 110)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [PMColors.surface, PMColors.surface.opacity(0.6)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 100, height: 100)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(PMColors.textTertiary.opacity(0.5))
                    )

                // Edit button
                Circle()
                    .fill(PMColors.primary)
                    .frame(width: 32, height: 32)
                    .overlay(
                        Image(systemName: "pencil")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                    )
                    .offset(x: 38, y: 38)
            }

            VStack(spacing: PMLayout.spacingXS) {
                HStack(spacing: PMLayout.spacingSM) {
                    Text("Harpreet, 25")
                        .font(PMFont.title2())
                        .foregroundStyle(PMColors.textPrimary)

                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(PMColors.primary)
                        .font(.system(size: 18))
                }

                Text("Toronto, ON")
                    .font(PMFont.subheadline())
                    .foregroundStyle(PMColors.textSecondary)
            }

            HStack(spacing: PMLayout.spacingSM) {
                PMBadge(text: "Sikh", style: .religion)
                PMBadge(text: "Diaspora Born", style: .region)
            }
        }
        .padding(.top, PMLayout.spacingMD)
    }

    // MARK: - Completion Card

    private var completionCard: some View {
        HStack(spacing: PMLayout.spacingMD) {
            // Progress ring
            ZStack {
                Circle()
                    .stroke(PMColors.surface, lineWidth: 4)
                    .frame(width: 50, height: 50)

                Circle()
                    .trim(from: 0, to: 0.75)
                    .stroke(PMColors.primaryGradient, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 50, height: 50)
                    .rotationEffect(.degrees(-90))

                Text("75%")
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.primary)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Complete your profile")
                    .font(PMFont.headline())
                    .foregroundStyle(PMColors.textPrimary)

                Text("Add more photos to get 3x more matches")
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.textSecondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(PMColors.textTertiary)
        }
        .padding(PMLayout.cardPadding)
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                .fill(PMColors.card)
                .pmShadow(PMShadow.subtle)
        )
        .padding(.horizontal, PMLayout.screenPadding)
    }

    // MARK: - Photo Grid

    private var photoGrid: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text("Photos")
                .font(PMFont.title3())
                .foregroundStyle(PMColors.textPrimary)
                .padding(.horizontal, PMLayout.screenPadding)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: PMLayout.spacingSM),
                GridItem(.flexible(), spacing: PMLayout.spacingSM),
                GridItem(.flexible(), spacing: PMLayout.spacingSM)
            ], spacing: PMLayout.spacingSM) {
                ForEach(0..<6, id: \.self) { index in
                    photoSlot(index: index, hasPhoto: index < 3)
                }
            }
            .padding(.horizontal, PMLayout.screenPadding)
        }
    }

    private func photoSlot(index: Int, hasPhoto: Bool) -> some View {
        RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
            .fill(hasPhoto ?
                LinearGradient(
                    colors: [PMColors.surface, PMColors.surface.opacity(0.6)],
                    startPoint: .top,
                    endPoint: .bottom
                ) :
                LinearGradient(
                    colors: [PMColors.surface.opacity(0.5), PMColors.surface.opacity(0.3)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .aspectRatio(3/4, contentMode: .fit)
            .overlay(
                Group {
                    if hasPhoto {
                        Image(systemName: "person.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(PMColors.textTertiary.opacity(0.4))
                    } else {
                        VStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(PMColors.primary.opacity(0.5))

                            Text("Add")
                                .font(PMFont.caption())
                                .foregroundStyle(PMColors.textTertiary)
                        }
                    }
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .stroke(
                        hasPhoto ? Color.clear : PMColors.textTertiary.opacity(0.2),
                        style: hasPhoto ? StrokeStyle() : StrokeStyle(lineWidth: 1.5, dash: [6, 4])
                    )
            )
    }

    // MARK: - Prompts

    private var promptsSection: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text("Prompts")
                .font(PMFont.title3())
                .foregroundStyle(PMColors.textPrimary)
                .padding(.horizontal, PMLayout.screenPadding)

            VStack(spacing: PMLayout.spacingSM) {
                promptCard(
                    prompt: "My go-to order at a Punjabi restaurant is...",
                    answer: "Butter chicken with extra naan, always."
                )
                promptCard(
                    prompt: "A perfect Sunday looks like...",
                    answer: "Gurdwara in the morning, brunch with friends, and an evening drive."
                )
            }
            .padding(.horizontal, PMLayout.screenPadding)
        }
    }

    private func promptCard(prompt: String, answer: String) -> some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text(prompt)
                .font(PMFont.caption())
                .foregroundStyle(PMColors.primary)
                .textCase(.uppercase)
                .tracking(0.5)

            Text(answer)
                .font(PMFont.body())
                .foregroundStyle(PMColors.textPrimary)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .pmCard()
    }

    // MARK: - Settings

    private var settingsSection: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text("Settings")
                .font(PMFont.title3())
                .foregroundStyle(PMColors.textPrimary)
                .padding(.horizontal, PMLayout.screenPadding)

            VStack(spacing: 0) {
                settingsRow(icon: "bell.fill", title: "Notifications", color: PMColors.primary)
                settingsRow(icon: "lock.fill", title: "Privacy", color: PMColors.accent)
                settingsRow(icon: "crown.fill", title: "Premium", color: Color(hex: "FFD700"))
                settingsRow(icon: "questionmark.circle.fill", title: "Help & Support", color: PMColors.textSecondary, showDivider: false)
            }
            .background(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(PMColors.card)
                    .pmShadow(PMShadow.subtle)
            )
            .padding(.horizontal, PMLayout.screenPadding)
        }
    }

    private func settingsRow(icon: String, title: String, color: Color, showDivider: Bool = true) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: PMLayout.spacingSM) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(color)
                    .frame(width: 32)

                Text(title)
                    .font(PMFont.body())
                    .foregroundStyle(PMColors.textPrimary)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(PMColors.textTertiary)
            }
            .padding(.horizontal, PMLayout.cardPadding)
            .padding(.vertical, 14)

            if showDivider {
                Rectangle()
                    .fill(PMColors.surface)
                    .frame(height: 1)
                    .padding(.leading, 60)
            }
        }
    }
}

#Preview {
    ProfilePlaceholderView()
        .environment(AppState())
}
