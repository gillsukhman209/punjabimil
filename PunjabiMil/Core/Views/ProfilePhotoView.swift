//
//  ProfilePhotoView.swift
//  PunjabiMil
//

import SwiftUI

/// Reusable profile photo view — shows real image if available, gradient fallback otherwise
struct ProfilePhotoView: View {
    let profile: UserProfile
    var size: ProfilePhotoSize = .card

    enum ProfilePhotoSize {
        case small   // 40pt avatars (chat toolbar, etc)
        case medium  // 56pt avatars (messages list)
        case large   // 80pt avatars (profile header)
        case card    // full card photo (swipe cards, full profile)
        case match   // 120pt circles (match animation)

        var dimension: CGFloat {
            switch self {
            case .small: return 40
            case .medium: return 56
            case .large: return 80
            case .card: return 0 // fills parent
            case .match: return 120
            }
        }

        var initialFontSize: CGFloat {
            switch self {
            case .small: return 16
            case .medium: return 22
            case .large: return 32
            case .card: return 120
            case .match: return 48
            }
        }
    }

    private var hasPhoto: Bool {
        !profile.photoName.isEmpty
    }

    var body: some View {
        if size == .card {
            cardPhoto
        } else {
            circlePhoto
        }
    }

    // MARK: - Card Photo (for swipe cards, full profile)

    private var cardPhoto: some View {
        ZStack {
            if hasPhoto {
                Image(profile.photoName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                // Gradient fallback
                LinearGradient(
                    colors: profile.gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .overlay(
                    Text(String(profile.name.prefix(1)))
                        .font(.system(size: size.initialFontSize, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.3))
                )
            }
        }
    }

    // MARK: - Circle Photo (for avatars)

    private var circlePhoto: some View {
        Group {
            if hasPhoto {
                Image(profile.photoName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: size.dimension, height: size.dimension)
                    .clipShape(Circle())
            } else {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: profile.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: size.dimension, height: size.dimension)
                    .overlay(
                        Text(String(profile.name.prefix(1)))
                            .font(.system(size: size.initialFontSize, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                    )
            }
        }
    }
}
