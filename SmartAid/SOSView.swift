//
//  SOSView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

struct SOSView: View {
    @EnvironmentObject private var viewModel: EmergencyViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var isCountingDown = false
    @State private var callInitiated = false
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.red, Color.red.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                if !callInitiated {
                    VStack(spacing: 20) {
                        Text(isCountingDown ? "Calling Emergency Services" : "Emergency SOS")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        if isCountingDown {
                            Text("in \(viewModel.sosCountdown) seconds")
                                .font(.title2)
                                .foregroundColor(.white.opacity(0.9))
                        } else {
                            Text("Hold the button to call emergency services")
                                .font(.title3)
                                .foregroundColor(.white.opacity(0.9))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                    }
                    
                    Spacer()
                    
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.3))
                            .frame(width: 280, height: 280)
                            .scaleEffect(scale)
                        
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 240, height: 240)
                            .scaleEffect(scale)
                        
                        Button(action: {
                            if !isCountingDown {
                                startCountdown()
                            }
                        }) {
                            VStack(spacing: 10) {
                                Image(systemName: "phone.fill")
                                    .font(.system(size: 60))
                                
                                Text(isCountingDown ? "\(viewModel.sosCountdown)" : "SOS")
                                    .font(.system(size: isCountingDown ? 72 : 48, weight: .bold))
                            }
                            .foregroundColor(.red)
                            .frame(width: 200, height: 200)
                            .background(Color.white)
                            .clipShape(Circle())
                            .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 10)
                        }
                    }
                    
                    Spacer()
                    
                    if isCountingDown {
                        Button(action: {
                            cancelCountdown()
                        }) {
                            Text("Cancel")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.3))
                                .cornerRadius(15)
                        }
                        .padding(.horizontal, 40)
                    } else {
                        Button(action: {
                            dismiss()
                        }) {
                            HStack {
                                Image(systemName: "chevron.left")
                                Text("Back")
                            }
                            .foregroundColor(.white)
                            .font(.title3)
                        }
                    }
                } else {
                    VStack(spacing: 30) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 100))
                            .foregroundColor(.white)
                        
                        Text("Emergency Call Initiated")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        Text("Help is on the way")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.9))
                        
                        Spacer()
                        
                        Button(action: {
                            dismiss()
                        }) {
                            Text("Done")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(15)
                        }
                        .padding(.horizontal, 40)
                    }
                    .padding(.top, 100)
                }
            }
            .padding(.bottom, 50)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            startPulseAnimation()
        }
    }
    
    func startPulseAnimation() {
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            scale = 1.2
        }
    }
    
    func startCountdown() {
        isCountingDown = true
        viewModel.startSosCountdown {
            viewModel.callEmergency()
            callInitiated = true
        }
    }
    
    func cancelCountdown() {
        viewModel.cancelSos()
        isCountingDown = false
    }
}

#Preview {
    SOSView()
        .environmentObject(EmergencyViewModel())
}
