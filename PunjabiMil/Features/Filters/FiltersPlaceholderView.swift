//
//  FiltersPlaceholderView.swift
//  PunjabiMil
//

import SwiftUI

struct FiltersPlaceholderView: View {
    @State private var ageRange: ClosedRange<Double> = 21...30
    @State private var distance: Double = 25
    @State private var selectedReligions: Set<String> = ["Sikh"]
    @State private var selectedGender = "Women"

    private let religions = ["Sikh", "Hindu", "Muslim", "Prefer not to say"]
    private let genders = ["Women", "Men", "Everyone"]

    var body: some View {
        NavigationStack {
            ZStack {
                PMColors.background
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: PMLayout.spacingLG) {
                        // Gender
                        filterSection(title: "Show Me") {
                            HStack(spacing: PMLayout.spacingSM) {
                                ForEach(genders, id: \.self) { gender in
                                    PMChip(
                                        text: gender,
                                        isSelected: selectedGender == gender
                                    ) {
                                        selectedGender = gender
                                    }
                                }
                            }
                        }

                        // Age Range
                        filterSection(title: "Age Range") {
                            VStack(spacing: PMLayout.spacingSM) {
                                HStack {
                                    Text("\(Int(ageRange.lowerBound)) - \(Int(ageRange.upperBound))")
                                        .font(PMFont.title3())
                                        .foregroundStyle(PMColors.primary)

                                    Spacer()
                                }

                                // Placeholder for range slider
                                GeometryReader { geo in
                                    ZStack(alignment: .leading) {
                                        Capsule()
                                            .fill(PMColors.surface)
                                            .frame(height: 4)

                                        Capsule()
                                            .fill(PMColors.primaryGradient)
                                            .frame(width: geo.size.width * 0.5, height: 4)
                                            .offset(x: geo.size.width * 0.2)

                                        Circle()
                                            .fill(.white)
                                            .frame(width: 28, height: 28)
                                            .pmShadow(PMShadow.subtle)
                                            .overlay(Circle().fill(PMColors.primary).frame(width: 12, height: 12))
                                            .offset(x: geo.size.width * 0.2 - 14)

                                        Circle()
                                            .fill(.white)
                                            .frame(width: 28, height: 28)
                                            .pmShadow(PMShadow.subtle)
                                            .overlay(Circle().fill(PMColors.primary).frame(width: 12, height: 12))
                                            .offset(x: geo.size.width * 0.7 - 14)
                                    }
                                }
                                .frame(height: 28)
                            }
                        }

                        // Distance
                        filterSection(title: "Maximum Distance") {
                            VStack(spacing: PMLayout.spacingSM) {
                                HStack {
                                    Text("\(Int(distance)) km")
                                        .font(PMFont.title3())
                                        .foregroundStyle(PMColors.primary)

                                    Spacer()
                                }

                                Slider(value: $distance, in: 5...100, step: 1)
                                    .tint(PMColors.primary)
                            }
                        }

                        // Religion
                        filterSection(title: "Religion") {
                            FlowLayout(spacing: PMLayout.spacingSM) {
                                ForEach(religions, id: \.self) { religion in
                                    PMChip(
                                        text: religion,
                                        isSelected: selectedReligions.contains(religion)
                                    ) {
                                        if selectedReligions.contains(religion) {
                                            selectedReligions.remove(religion)
                                        } else {
                                            selectedReligions.insert(religion)
                                        }
                                    }
                                }
                            }
                        }

                        // Apply Button
                        Button("Apply Filters") {
                            // Apply
                        }
                        .buttonStyle(PMPrimaryButtonStyle())
                        .padding(.top, PMLayout.spacingMD)
                    }
                    .padding(PMLayout.screenPadding)
                }
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Reset") {
                        // Reset
                    }
                    .font(PMFont.subheadline())
                    .foregroundStyle(PMColors.primary)
                }
            }
        }
    }

    // MARK: - Filter Section

    private func filterSection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: PMLayout.spacingSM) {
            Text(title)
                .font(PMFont.headline())
                .foregroundStyle(PMColors.textPrimary)

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .pmCard()
    }
}

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }

    private func arrangeSubviews(proposal: ProposedViewSize, subviews: Subviews) -> (positions: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        return (positions, CGSize(width: maxWidth, height: y + rowHeight))
    }
}

#Preview {
    FiltersPlaceholderView()
        .environment(AppState())
}
