//
//  EmergencyDetailView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

struct EmergencyDetailView: View {
    @EnvironmentObject private var viewModel: EmergencyViewModel
    @Environment(\.dismiss) private var dismiss
    let emergency: Emergency
    
    var categoryColor: Color {
        switch emergency.category.color {
        case "red": return .red
        case "orange": return .orange
        case "blue": return .blue
        case "yellow": return .yellow
        case "purple": return .purple
        default: return .gray
        }
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                ZStack {
                    categoryColor
                        .ignoresSafeArea(edges: .top)
                        .frame(height: 200)
                    
                    VStack(spacing: 15) {
                        HStack {
                            Button(action: {
                                dismiss()
                            }) {
                                Image(systemName: "chevron.left")
                                    .font(.title2)
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(Color.white.opacity(0.2))
                                    .clipShape(Circle())
                            }
                            Spacer()
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                        
                        Image(systemName: emergency.icon)
                            .font(.system(size: 60))
                            .foregroundColor(.white)
                        
                        Text(emergency.title)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 10)
                    .padding(.bottom, 20)
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 25) {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("What to Do")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(Array(emergency.steps.enumerated()), id: \.offset) { index, step in
                                    HStack(alignment: .top, spacing: 12) {
                                        Text("\(index + 1)")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .frame(width: 30, height: 30)
                                            .background(categoryColor)
                                            .clipShape(Circle())
                                        
                                        Text(step)
                                            .font(.body)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.orange)
                                Text("What NOT to Do")
                                    .font(.title2)
                                    .fontWeight(.bold)
                            }
                            
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(emergency.warnings, id: \.self) { warning in
                                    HStack(alignment: .top, spacing: 12) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.red)
                                            .font(.title3)
                                        
                                        Text(warning)
                                            .font(.body)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                }
                            }
                            .padding()
                            .background(Color.orange.opacity(0.1))
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            
            VStack {
                Spacer()
                
                Button(action: {
                    viewModel.callEmergency()
                }) {
                    HStack {
                        Image(systemName: "phone.fill")
                        Text("Call Emergency Services")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(15)
                    .shadow(color: .red.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
                .background(
                    LinearGradient(
                        colors: [Color(.systemBackground).opacity(0), Color(.systemBackground)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 120)
                )
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    EmergencyDetailView(
        emergency: Emergency(
            id: "test",
            title: "Medical Emergency",
            icon: "cross.case.fill",
            category: .medical,
            steps: ["Step 1", "Step 2", "Step 3"],
            warnings: ["Warning 1", "Warning 2"],
            description: "Test description"
        )
    )
    .environmentObject(EmergencyViewModel())
}
