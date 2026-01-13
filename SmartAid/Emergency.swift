//
//  Emergency.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import Foundation

// MARK: - Emergency Model
struct Emergency: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let icon: String
    let category: EmergencyCategory
    let steps: [String]
    let warnings: [String]
    let description: String
}

enum EmergencyCategory: String, Codable, CaseIterable {
    case medical = "Medical"
    case fire = "Fire"
    case police = "Police"
    case accident = "Accident"
    case naturalDisaster = "Natural Disaster"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .medical: return "cross.case.fill"
        case .fire: return "flame.fill"
        case .police: return "shield.fill"
        case .accident: return "car.fill"
        case .naturalDisaster: return "cloud.bolt.fill"
        case .other: return "exclamationmark.triangle.fill"
        }
    }
    
    var color: String {
        switch self {
        case .medical: return "red"
        case .fire: return "orange"
        case .police: return "blue"
        case .accident: return "yellow"
        case .naturalDisaster: return "purple"
        case .other: return "gray"
        }
    }
}

// MARK: - Emergency Contact Model
struct EmergencyContact: Identifiable, Codable {
    var id: String
    var name: String
    var phone: String
    var relationship: String
}

// MARK: - Emergency Service Model
struct EmergencyService: Identifiable, Codable {
    let id: String
    let name: String
    let type: String
    let distance: String
    let phone: String
    let latitude: Double
    let longitude: Double
}

// MARK: - User Profile Model
struct UserProfile: Codable {
    var name: String
    var email: String
    var bloodType: String
    var allergies: [String]
    var medicalConditions: [String]
}
