//
//  PaywallPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct PaywallPlaceholderView: View {
    @State private var selectedPlan = 1
    @State private var animateGlow = false

    private let plans: [PricingPlan] = [
        .init(id: 0, title: "1 Month", price: "$14.99", perMonth: "$14.99/mo", savings: nil),
        .init(id: 1, title: "6 Months", price: "$59.99", perMonth: "$9.99/mo", savings: "Save 33%"),
        .init(id: 2, title: "12 Months", price: "$89.99", perMonth: "$7.49/mo", savings: "Best Value"),
    ]

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [PMColors.accent.opacity(0.05), PMColors.background, PMColors.primary.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: PMLayout.spacingLG) {
                    // Crown Header
                    crownHeader

                    // Features
                    featuresSection

                    // Pricing
                    pricingSection

                    // CTA
                    ctaSection

                    // Terms
                    termsText
                }
                .padding(PMLayout.screenPadding)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                animateGlow = true
            }
        }
    }

    // MARK: - Crown Header

    private var crownHeader: some View {
        VStack(spacing: PMLayout.spacingMD) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "FFD700"), Color(hex: "FFA500")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)
                    .blur(radius: animateGlow ? 20 : 15)
                    .opacity(0.4)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "FFD700"), Color(hex: "FFA500")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 64, height: 64)
                    .overlay(
                        Image(systemName: "crown.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(.white)
                    )
                    .shadow(color: Color(hex: "FFD700").opacity(0.4), radius: 12, y: 6)
            }

            VStack(spacing: PMLayout.spacingXS) {
                Text("PunjabiMil Premium")
                    .font(PMFont.title())
                    .foregroundStyle(PMColors.textPrimary)

                Text("Unlock the full experience")
                    .font(PMFont.callout())
                    .foregroundStyle(PMColors.textSecondary)
            }
        }
        .padding(.top, PMLayout.spacingLG)
    }

    // MARK: - Features

    private var featuresSection: some View {
        VStack(spacing: 0) {
            featureRow(icon: "infinity", title: "Unlimited Swipes", subtitle: "No daily limits", color: PMColors.primary)
            featureRow(icon: "eye.fill", title: "See Who Likes You", subtitle: "Don't miss a match", color: PMColors.accent)
            featureRow(icon: "arrow.uturn.backward.circle.fill", title: "Rewind Swipes", subtitle: "Undo accidental passes", color: PMColors.swipeSuperLike)
            featureRow(icon: "location.fill", title: "Change Location", subtitle: "Connect across cities", color: PMColors.success, showDivider: false)
        }
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                .fill(PMColors.card)
                .pmShadow(PMShadow.card)
        )
    }

    private func featureRow(icon: String, title: String, subtitle: String, color: Color, showDivider: Bool = true) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: PMLayout.spacingSM) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundStyle(color)
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(color.opacity(0.1))
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(PMFont.headline())
                        .foregroundStyle(PMColors.textPrimary)

                    Text(subtitle)
                        .font(PMFont.caption())
                        .foregroundStyle(PMColors.textSecondary)
                }

                Spacer()

                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(PMColors.success)
                    .font(.system(size: 20))
            }
            .padding(.horizontal, PMLayout.cardPadding)
            .padding(.vertical, 14)

            if showDivider {
                Rectangle()
                    .fill(PMColors.surface)
                    .frame(height: 1)
                    .padding(.leading, 72)
            }
        }
    }

    // MARK: - Pricing

    private var pricingSection: some View {
        VStack(spacing: PMLayout.spacingSM) {
            ForEach(plans, id: \.id) { plan in
                pricingCard(plan: plan)
            }
        }
    }

    private func pricingCard(plan: PricingPlan) -> some View {
        let isSelected = selectedPlan == plan.id

        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedPlan = plan.id
            }
        } label: {
            HStack {
                // Radio
                Circle()
                    .stroke(isSelected ? PMColors.primary : PMColors.textTertiary, lineWidth: 2)
                    .frame(width: 24, height: 24)
                    .overlay(
                        Circle()
                            .fill(isSelected ? PMColors.primary : Color.clear)
                            .frame(width: 14, height: 14)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: PMLayout.spacingSM) {
                        Text(plan.title)
                            .font(PMFont.headline())
                            .foregroundStyle(PMColors.textPrimary)

                        if let savings = plan.savings {
                            Text(savings)
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(
                                    Capsule()
                                        .fill(plan.id == 2 ? AnyShapeStyle(PMColors.warmGradient) : AnyShapeStyle(PMColors.primaryGradient))
                                )
                        }
                    }

                    Text(plan.perMonth)
                        .font(PMFont.caption())
                        .foregroundStyle(PMColors.textSecondary)
                }

                Spacer()

                Text(plan.price)
                    .font(PMFont.title3())
                    .foregroundStyle(isSelected ? PMColors.primary : PMColors.textPrimary)
            }
            .padding(PMLayout.cardPadding)
            .background(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(PMColors.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                            .stroke(isSelected ? PMColors.primary : Color.clear, lineWidth: 2)
                    )
                    .pmShadow(isSelected ? PMShadow.card : PMShadow.subtle)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - CTA

    private var ctaSection: some View {
        VStack(spacing: PMLayout.spacingSM) {
            Button("Continue") {
                // Purchase
            }
            .buttonStyle(PMPrimaryButtonStyle())

            Button("Restore Purchases") {
                // Restore
            }
            .buttonStyle(PMGhostButtonStyle())
        }
    }

    // MARK: - Terms

    private var termsText: some View {
        Text("Recurring billing. Cancel anytime.\nBy subscribing, you agree to our Terms & Privacy Policy.")
            .font(PMFont.caption())
            .foregroundStyle(PMColors.textTertiary)
            .multilineTextAlignment(.center)
            .padding(.bottom, PMLayout.spacingLG)
    }

    // MARK: - Model

    private struct PricingPlan {
        let id: Int
        let title: String
        let price: String
        let perMonth: String
        let savings: String?
    }
}

#Preview {
    PaywallPlaceholderView()
        .environment(AppState())
}
