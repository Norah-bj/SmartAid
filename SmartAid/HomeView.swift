//
//  HomeView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var viewModel: EmergencyViewModel
    @State private var selectedTab = 0
    @State private var navigateToSOS = false
    @State private var selectedEmergency: Emergency?
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                TabView(selection: $selectedTab) {
                    DashboardView(
                        navigateToSOS: $navigateToSOS,
                        selectedEmergency: $selectedEmergency
                    )
                    .tag(0)
                    
                    MapView()
                        .tag(1)
                    
                    ProfileView()
                        .tag(2)
                }
                
                CustomTabBar(selectedTab: $selectedTab)
            }
            .navigationBarBackButtonHidden(true)
            .navigationDestination(isPresented: $navigateToSOS) {
                SOSView()
            }
            .navigationDestination(item: $selectedEmergency) { emergency in
                EmergencyDetailView(emergency: emergency)
            }
        }
    }
}

struct DashboardView: View {
    @EnvironmentObject private var viewModel: EmergencyViewModel
    @Binding var navigateToSOS: Bool
    @Binding var selectedEmergency: Emergency?
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Hello,")
                            .font(.title3)
                            .foregroundColor(.secondary)
                        Text(viewModel.userProfile.name)
                            .font(.system(size: 32, weight: .bold))
                    }
                    
                    Spacer()
                    
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                Button(action: {
                    navigateToSOS = true
                }) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.title)
                        Text("EMERGENCY SOS")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 25)
                    .background(
                        LinearGradient(
                            colors: [Color.red, Color.red.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(20)
                    .shadow(color: .red.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("Emergency Categories")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(EmergencyCategory.allCases, id: \.self) { category in
                            EmergencyCategoryCard(category: category) {
                                if let emergency = viewModel.getEmergency(for: category) {
                                    selectedEmergency = emergency
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 100)
            }
        }
    }
}

struct EmergencyCategoryCard: View {
    let category: EmergencyCategory
    let action: () -> Void
    
    var categoryColor: Color {
        switch category.color {
        case "red": return .red
        case "orange": return .orange
        case "blue": return .blue
        case "yellow": return .yellow
        case "purple": return .purple
        default: return .gray
        }
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 15) {
                Image(systemName: category.icon)
                    .font(.system(size: 40))
                    .foregroundColor(categoryColor)
                
                Text(category.rawValue)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 25)
            .background(Color(.systemGray6))
            .cornerRadius(15)
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Int
    
    var body: some View {
        HStack(spacing: 0) {
            TabBarButton(icon: "house.fill", title: "Home", isSelected: selectedTab == 0) {
                selectedTab = 0
            }
            
            TabBarButton(icon: "map.fill", title: "Map", isSelected: selectedTab == 1) {
                selectedTab = 1
            }
            
            TabBarButton(icon: "person.fill", title: "Profile", isSelected: selectedTab == 2) {
                selectedTab = 2
            }
        }
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: -5)
    }
}

struct TabBarButton: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 5) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(isSelected ? .red : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(EmergencyViewModel())
}
