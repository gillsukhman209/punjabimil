//
//  FullProfileView.swift
//  PunjabiMil
//

import SwiftUI

struct FullProfileView: View {
    let profile: UserProfile
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: PMLayout.spacingLG) {
                    // Hero photo
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(
                            colors: profile.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 420)
                        .overlay(
                            Text(String(profile.name.prefix(1)))
                                .font(.system(size: 160, weight: .bold, design: .rounded))
                                .foregroundStyle(.white.opacity(0.2))
                        )
                        .overlay(alignment: .bottom) {
                            LinearGradient(
                                colors: [.clear, .black.opacity(0.6)],
                                startPoint: .center,
                                endPoint: .bottom
                            )
                        }

                        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
                            HStack(alignment: .firstTextBaseline, spacing: PMLayout.spacingSM) {
                                Text(profile.name)
                                    .font(.system(size: 34, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white)

                                Text("\(profile.age)")
                                    .font(.system(size: 26, weight: .regular, design: .rounded))
                                    .foregroundStyle(.white.opacity(0.85))

                                if profile.isVerified {
                                    Image(systemName: "checkmark.seal.fill")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 22))
                                }
                            }

                            HStack(spacing: PMLayout.spacingXS) {
                                Image(systemName: "location.fill")
                                    .font(.system(size: 13))
                                Text("\(profile.city) · \(profile.distance) km away")
                                    .font(PMFont.subheadline())
                            }
                            .foregroundStyle(.white.opacity(0.8))
                        }
                        .padding(PMLayout.spacingLG)
                    }

                    // Badges
                    HStack(spacing: PMLayout.spacingSM) {
                        PMBadge(text: profile.religion, style: .religion)
                        PMBadge(text: profile.region, style: .region)

                        if profile.isOnline {
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(PMColors.online)
                                    .frame(width: 8, height: 8)
                                Text("Online")
                                    .font(PMFont.caption())
                                    .foregroundStyle(PMColors.online)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Capsule().fill(PMColors.online.opacity(0.1)))
                        }

                        Spacer()
                    }
                    .padding(.horizontal, PMLayout.screenPadding)

                    // Bio
                    VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
                        Text("About")
                            .font(PMFont.headline())
                            .foregroundStyle(PMColors.textPrimary)

                        Text(profile.bio)
                            .font(PMFont.body())
                            .foregroundStyle(PMColors.textSecondary)
                            .lineSpacing(4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .pmCard()
                    .padding(.horizontal, PMLayout.screenPadding)

                    // Prompts
                    ForEach(Array(profile.prompts.enumerated()), id: \.offset) { _, prompt in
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
                        .padding(.horizontal, PMLayout.screenPadding)
                    }

                    // More photos placeholder
                    VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
                        Text("More Photos")
                            .font(PMFont.headline())
                            .foregroundStyle(PMColors.textPrimary)
                            .padding(.horizontal, PMLayout.screenPadding)

                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: PMLayout.spacingSM),
                            GridItem(.flexible(), spacing: PMLayout.spacingSM),
                        ], spacing: PMLayout.spacingSM) {
                            ForEach(0..<4, id: \.self) { i in
                                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                profile.gradientColors[0].opacity(0.6 + Double(i) * 0.1),
                                                profile.gradientColors[1].opacity(0.4 + Double(i) * 0.15)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .aspectRatio(3/4, contentMode: .fit)
                                    .overlay(
                                        Image(systemName: "person.fill")
                                            .font(.system(size: 30))
                                            .foregroundStyle(.white.opacity(0.3))
                                    )
                            }
                        }
                        .padding(.horizontal, PMLayout.screenPadding)
                    }

                    Spacer(minLength: 100)
                }
            }
            .ignoresSafeArea(edges: .top)
            .background(PMColors.background)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 32, height: 32)
                            .background(Circle().fill(.black.opacity(0.4)))
                    }
                }
            }
        }
    }
}

#Preview {
    FullProfileView(profile: MockProfiles.datingProfiles[0])
}
