//
//  RootView.swift
//  piepaw
//
//  Created by Pardip Bhatti on 13/01/26.
//

import SwiftUI

struct RootView: View {
    @State var currentIndex: Int = 0
    let data = OnboardingModel.onboardingData
    var loginTapped: () -> Void
    
    var body: some View {
        TabView(selection: $currentIndex) {
            ForEach(data) { item in
                OnboardingItem(currentIndex: $currentIndex, onboardingItem: item, loginTapped: {
                    loginTapped()
                })
                    .tag(item.tag)
            }
        }
        .overlay(alignment: .top) {
            HStack {
                ForEach(0..<3) { index in
                   Capsule()
                        .fill(index == currentIndex ? .white : .gray)
                        .frame(width: 50, height: 4)
                        .animation(.easeIn, value: currentIndex)
                }
            }
            .padding(.top, 60)
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        .ignoresSafeArea()
    }
}

#Preview {
    RootView(loginTapped: {
        print("button tapped")
    })
}
