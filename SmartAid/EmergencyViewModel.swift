//
//  EmergencyViewModel.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import Foundation
import SwiftUI

class EmergencyViewModel: ObservableObject {
    @Published var emergencies: [Emergency] = []
    @Published var emergencyContacts: [EmergencyContact] = []
    @Published var userProfile: UserProfile = UserProfile(
        name: "John Doe",
        email: "john.doe@example.com",
        bloodType: "O+",
        allergies: ["Penicillin", "Peanuts"],
        medicalConditions: ["Asthma"]
    )
    
    @Published var sosCountdown: Int = 5
    @Published var isSosActive: Bool = false
    var sosTimer: Timer?
    
    init() {
        loadEmergencies()
        loadEmergencyContacts()
    }
    
    // MARK: - Load Emergencies from JSON
    func loadEmergencies() {
        guard let url = Bundle.main.url(forResource: "emergencies", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decodedEmergencies = try? JSONDecoder().decode([Emergency].self, from: data) else {
            print("Failed to load emergencies.json")
            return
        }
        self.emergencies = decodedEmergencies
    }
    
    // MARK: - Load Mock Emergency Contacts
    func loadEmergencyContacts() {
        emergencyContacts = [
            EmergencyContact(id: UUID().uuidString, name: "Jane Doe", phone: "+1234567890", relationship: "Spouse"),
            EmergencyContact(id: UUID().uuidString, name: "Dr. Smith", phone: "+1987654321", relationship: "Doctor"),
            EmergencyContact(id: UUID().uuidString, name: "Mom", phone: "+1122334455", relationship: "Mother")
        ]
    }
    
    // MARK: - Emergency Contact Management
    func addContact(name: String, phone: String, relationship: String) {
        let newContact = EmergencyContact(
            id: UUID().uuidString,
            name: name,
            phone: phone,
            relationship: relationship
        )
        emergencyContacts.append(newContact)
    }
    
    func removeContact(at indexSet: IndexSet) {
        emergencyContacts.remove(atOffsets: indexSet)
    }
    
    // MARK: - SOS Countdown Logic
    func startSosCountdown(completion: @escaping () -> Void) {
        isSosActive = true
        sosCountdown = 5
        
        sosTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] timer in
            guard let self = self else { return }
            
            if self.sosCountdown > 0 {
                self.sosCountdown -= 1
            } else {
                timer.invalidate()
                self.sosTimer = nil
                self.isSosActive = false
                completion()
            }
        }
    }
    
    func cancelSos() {
        sosTimer?.invalidate()
        sosTimer = nil
        isSosActive = false
        sosCountdown = 5
    }
    
    // MARK: - Emergency Call
    func callEmergency() {
        if let url = URL(string: "tel://112") {
            UIApplication.shared.open(url)
        }
    }
    
    // MARK: - Get Emergency by Category
    func getEmergency(for category: EmergencyCategory) -> Emergency? {
        return emergencies.first { $0.category == category }
    }
}
