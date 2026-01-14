//
//  OnboardingItem.swift
//  piepaw
//
//  Created by Pardip Bhatti on 13/01/26.
//

import SwiftUI

struct OnboardingItem: View {
    @Binding var currentIndex: Int
    var onboardingItem: OnboardingModel
    var loginTapped: () -> Void
    
    var body: some View {
        ZStack {
            Image(onboardingItem.background)
                .resizable()
                .ignoresSafeArea()
            VStack(alignment: .leading) {
                Spacer()
                Image(onboardingItem.icon)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(onboardingItem.title)
                        .font(.largeTitle)
                        .fontWeight(.black)
                        .lineHeight(.tight)
                    
                    Text(onboardingItem.description)
                        .font(.body)
                    
                }
                .foregroundStyle(.white)
                
                HStack {
                    if currentIndex != 2 {
                        Button {
                            loginTapped()
                        } label: {
                            HStack {
                                Text("Skip")
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .glassEffect(.clear)
                         
                        Button {
                            withAnimation {
                                currentIndex += 1
                            }
                        } label: {
                            HStack {
                                Text("Next")
                                    .foregroundStyle(.black)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(.white)
                        .clipShape(.rect(cornerRadius: 50))
                    } else {
                        
                        Button {
                           loginTapped()
                        } label: {
                            HStack {
                                Text("Login")
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .glassEffect(.clear)
                    }
                }
                .padding(.vertical)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .padding(.horizontal)
        }
    }
}

#Preview {
    OnboardingItem(currentIndex: .constant(0), onboardingItem: OnboardingModel.onboardingData[0], loginTapped: {
        print("button tapped")
    })
}
