//
//  OnboardingView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @State private var navigateToLogin = false
    
    let pages = [
        OnboardingPage(
            icon: "cross.case.fill",
            title: "Emergency Assistance",
            description: "Get immediate help when you need it most. Access emergency services at your fingertips."
        ),
        OnboardingPage(
            icon: "phone.fill",
            title: "Quick Access",
            description: "One tap to call emergency services. Fast response when every second counts."
        ),
        OnboardingPage(
            icon: "list.clipboard.fill",
            title: "Step-by-Step Guidance",
            description: "Follow clear instructions for various emergency situations until help arrives."
        )
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    HStack {
                        Spacer()
                        Button("Skip") {
                            navigateToLogin = true
                        }
                        .foregroundColor(.red)
                        .padding()
                    }
                    
                    TabView(selection: $currentPage) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            OnboardingPageView(page: pages[index])
                                .tag(index)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .always))
                    .indexViewStyle(.page(backgroundDisplayMode: .always))
                    
                    Button(action: {
                        if currentPage < pages.count - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            navigateToLogin = true
                        }
                    }) {
                        Text(currentPage == pages.count - 1 ? "Get Started" : "Next")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(15)
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 30)
                }
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                LoginView()
            }
        }
    }
}

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: page.icon)
                .font(.system(size: 120))
                .foregroundColor(.red)
            
            Text(page.title)
                .font(.system(size: 32, weight: .bold))
                .multilineTextAlignment(.center)
            
            Text(page.description)
                .font(.system(size: 18))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
}
