//
//  ProfileView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var viewModel: EmergencyViewModel
    @State private var showingAddContact = false
    @State private var navigateToLogin = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 25) {
                    VStack(spacing: 15) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 100))
                            .foregroundColor(.red)
                        
                        Text(viewModel.userProfile.name)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text(viewModel.userProfile.email)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Medical Information")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            InfoRow(icon: "drop.fill", title: "Blood Type", value: viewModel.userProfile.bloodType)
                            
                            InfoRow(
                                icon: "exclamationmark.triangle.fill",
                                title: "Allergies",
                                value: viewModel.userProfile.allergies.joined(separator: ", ")
                            )
                            
                            InfoRow(
                                icon: "heart.text.square.fill",
                                title: "Medical Conditions",
                                value: viewModel.userProfile.medicalConditions.joined(separator: ", ")
                            )
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(15)
                        .padding(.horizontal)
                    }
                    
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("Emergency Contacts")
                                .font(.headline)
                            
                            Spacer()
                            
                            Button(action: {
                                showingAddContact = true
                            }) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)
                                    .foregroundColor(.red)
                            }
                        }
                        .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            ForEach(viewModel.emergencyContacts) { contact in
                                ContactRow(contact: contact) {
                                    if let index = viewModel.emergencyContacts.firstIndex(where: { $0.id == contact.id }) {
                                        viewModel.removeContact(at: IndexSet(integer: index))
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    VStack(spacing: 12) {
                        SettingsButton(icon: "gearshape.fill", title: "Settings", action: {})
                        SettingsButton(icon: "bell.fill", title: "Notifications", action: {})
                        SettingsButton(icon: "questionmark.circle.fill", title: "Help & Support", action: {})
                        
                        Button(action: {
                            navigateToLogin = true
                        }) {
                            HStack {
                                Image(systemName: "arrow.right.square.fill")
                                    .foregroundColor(.red)
                                Text("Logout")
                                    .foregroundColor(.red)
                                    .fontWeight(.semibold)
                                Spacer()
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 100)
                }
            }
            .sheet(isPresented: $showingAddContact) {
                AddContactSheet(viewModel: viewModel, isPresented: $showingAddContact)
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                LoginView()
            }
        }
    }
}

struct InfoRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.red)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            
            Spacer()
        }
    }
}

struct ContactRow: View {
    let contact: EmergencyContact
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: "person.circle.fill")
                .font(.title2)
                .foregroundColor(.red)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(contact.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(contact.relationship)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                if let url = URL(string: "tel://\(contact.phone)") {
                    UIApplication.shared.open(url)
                }
            }) {
                Image(systemName: "phone.fill")
                    .foregroundColor(.white)
                    .padding(10)
                    .background(Color.green)
                    .clipShape(Circle())
            }
            
            Button(action: onDelete) {
                Image(systemName: "trash.fill")
                    .foregroundColor(.white)
                    .padding(10)
                    .background(Color.red)
                    .clipShape(Circle())
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct SettingsButton: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.primary)
                Text(title)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
                    .font(.caption)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

struct AddContactSheet: View {
    @ObservedObject var viewModel: EmergencyViewModel
    @Binding var isPresented: Bool
    
    @State private var name = ""
    @State private var phone = ""
    @State private var relationship = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Contact Information") {
                    TextField("Name", text: $name)
                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                    TextField("Relationship", text: $relationship)
                }
            }
            .navigationTitle("Add Emergency Contact")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        viewModel.addContact(name: name, phone: phone, relationship: relationship)
                        isPresented = false
                    }
                    .disabled(name.isEmpty || phone.isEmpty || relationship.isEmpty)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(EmergencyViewModel())
}
