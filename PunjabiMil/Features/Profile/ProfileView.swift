//
//  ProfileView.swift
//  PunjabiMil
//

import SwiftUI

struct ProfileView: View {
    @State private var showSettings = false

    // Mock "my" profile
    private let myProfile = MockProfiles.datingProfiles[14] // Sukhman

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingLG) {
                        profileHeader
                        completionCard
                        photoGrid
                        promptsSection
                        settingsSection

                        Spacer(minLength: PMLayout.spacingXXL)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    } label: {
                        Image(systemName: "pencil")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(PMColors.primary)
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 16))
                            .foregroundStyle(PMColors.textSecondary)
                    }
                }
            }
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        VStack(spacing: PMLayout.spacingMD) {
            ZStack {
                Circle()
                    .stroke(PMColors.primaryGradient, lineWidth: 3)
                    .frame(width: 114, height: 114)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: myProfile.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 104, height: 104)
                    .overlay(
                        Text(String(myProfile.name.prefix(1)))
                            .font(.system(size: 42, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                    )

                // Camera button
                Circle()
                    .fill(PMColors.primary)
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: "camera.fill")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                    )
                    .shadow(color: PMColors.primary.opacity(0.3), radius: 6, y: 3)
                    .offset(x: 38, y: 38)
            }

            VStack(spacing: PMLayout.spacingXS) {
                HStack(spacing: PMLayout.spacingSM) {
                    Text("\(myProfile.name), \(myProfile.age)")
                        .font(PMFont.title2())
                        .foregroundStyle(PMColors.textPrimary)

                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(PMColors.primary)
                        .font(.system(size: 18))
                }

                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.system(size: 11))
                    Text(myProfile.city)
                        .font(PMFont.subheadline())
                }
                .foregroundStyle(PMColors.textSecondary)
            }

            HStack(spacing: PMLayout.spacingSM) {
                PMBadge(text: myProfile.religion, style: .religion)
                PMBadge(text: myProfile.region, style: .region)
            }
        }
        .padding(.top, PMLayout.spacingMD)
    }

    // MARK: - Completion Card

    private var completionCard: some View {
        HStack(spacing: PMLayout.spacingMD) {
            ZStack {
                Circle()
                    .stroke(PMColors.surface, lineWidth: 4)
                    .frame(width: 52, height: 52)

                Circle()
                    .trim(from: 0, to: 0.8)
                    .stroke(PMColors.primaryGradient, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 52, height: 52)
                    .rotationEffect(.degrees(-90))

                Text("80%")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(PMColors.primary)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Almost there!")
                    .font(PMFont.headline())
                    .foregroundStyle(PMColors.textPrimary)

                Text("Complete your profile for 3x more matches")
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.textSecondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(PMColors.textTertiary)
        }
        .pmCard()
        .padding(.horizontal, PMLayout.screenPadding)
    }

    // MARK: - Photo Grid

    private var photoGrid: some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            HStack {
                Text("Photos")
                    .font(PMFont.title3())
                    .foregroundStyle(PMColors.textPrimary)

                Spacer()

                Text("3/6")
                    .font(PMFont.caption())
                    .foregroundStyle(PMColors.textTertiary)
            }
            .padding(.horizontal, PMLayout.screenPadding)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: PMLayout.spacingSM),
                GridItem(.flexible(), spacing: PMLayout.spacingSM),
                GridItem(.flexible(), spacing: PMLayout.spacingSM)
            ], spacing: PMLayout.spacingSM) {
                ForEach(0..<6, id: \.self) { index in
                    photoSlot(index: index)
                }
            }
            .padding(.horizontal, PMLayout.screenPadding)
        }
    }

    private func photoSlot(index: Int) -> some View {
        let hasPhoto = index < 3
        let slotGradients: [[Color]] = [
            myProfile.gradientColors,
            [Color(hex: "a29bfe"), Color(hex: "6c5ce7")],
            [Color(hex: "fd79a8"), Color(hex: "e84393")],
        ]

        return RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
            .fill(
                hasPhoto
                    ? LinearGradient(
                        colors: slotGradients[index],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    : LinearGradient(
                        colors: [PMColors.surface, PMColors.surface.opacity(0.6)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
            )
            .aspectRatio(3/4, contentMode: .fit)
            .overlay(
                Group {
                    if hasPhoto {
                        // Photo indicator
                        VStack {
                            Spacer()
                            if index == 0 {
                                Text("Main")
                                    .font(.system(size: 10, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Capsule().fill(.black.opacity(0.4)))
                                    .padding(8)
                            }
                        }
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
                ForEach(Array(myProfile.prompts.enumerated()), id: \.offset) { _, prompt in
                    VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
                        Text(prompt.question)
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundStyle(PMColors.primary)
                            .textCase(.uppercase)
                            .tracking(0.5)

                        Text(prompt.answer)
                            .font(PMFont.body())
                            .foregroundStyle(PMColors.textPrimary)
                            .lineSpacing(4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .pmCard()
                }
            }
            .padding(.horizontal, PMLayout.screenPadding)
        }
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
                settingsRow(icon: "crown.fill", title: "PunjabiMil Premium", color: Color(hex: "FFD700"))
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
                    .frame(width: 36, height: 36)
                    .background(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(color.opacity(0.1))
                    )

                Text(title)
                    .font(PMFont.body())
                    .foregroundStyle(PMColors.textPrimary)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(PMColors.textTertiary)
            }
            .padding(.horizontal, PMLayout.cardPadding)
            .padding(.vertical, 12)

            if showDivider {
                Rectangle()
                    .fill(PMColors.surface)
                    .frame(height: 1)
                    .padding(.leading, 64)
            }
        }
    }
}

#Preview {
    ProfileView()
        .environment(AppState())
}
