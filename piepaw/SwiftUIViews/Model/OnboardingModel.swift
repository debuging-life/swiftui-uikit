//
//  OnboardingModel.swift
//  piepaw
//
//  Created by Pardip Bhatti on 13/01/26.
//

import Foundation
import SwiftUI

struct OnboardingModel: Identifiable {
    var id = UUID()
    var title: String
    var description: String
    var background: ImageResource
    var icon: ImageResource
    var tag: Int
}

extension OnboardingModel {
    static var onboardingData: [OnboardingModel] = [
        .init(
            title: "Just Discover Pets You’ll Love",
            description: "Browse verified pets from responsible breeders and trusted communities around you.",
            background: .onboarding1,
            icon: .iconOnboarding1,
            tag: 0
        ),
        .init(
            title: "Transparency You Can Trust",
            description: "Every pet comes with health records, vaccines, and breeder verification — all in one place.",
            background: .onboarding2,
            icon: .iconOnboarding2,
            tag: 1
        ),
        .init(
            title: "Safe & Confident Pet Buying",
            description: "We guide you through every step to ensure a secure and transparent experience.",
            background: .onboarding3,
            icon: .iconOnboarding3,
            tag: 2
        )
    ]
}
