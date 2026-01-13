//
//  MapView.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI
import MapKit

struct MapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    @State private var selectedService: EmergencyService?
    
    let emergencyServices = [
        EmergencyService(
            id: "1",
            name: "City Hospital Emergency",
            type: "Hospital",
            distance: "0.8 km",
            phone: "112",
            latitude: 37.7749,
            longitude: -122.4194
        ),
        EmergencyService(
            id: "2",
            name: "Fire Station 12",
            type: "Fire Station",
            distance: "1.2 km",
            phone: "112",
            latitude: 37.7799,
            longitude: -122.4144
        ),
        EmergencyService(
            id: "3",
            name: "Police Station Central",
            type: "Police",
            distance: "1.5 km",
            phone: "112",
            latitude: 37.7699,
            longitude: -122.4244
        )
    ]
    
    var body: some View {
        ZStack(alignment: .top) {
            Map(coordinateRegion: $region, annotationItems: emergencyServices) { service in
                MapAnnotation(coordinate: CLLocationCoordinate2D(
                    latitude: service.latitude,
                    longitude: service.longitude
                )) {
                    Button(action: {
                        selectedService = service
                    }) {
                        VStack {
                            Image(systemName: iconForServiceType(service.type))
                                .font(.title2)
                                .foregroundColor(.white)
                                .padding(10)
                                .background(colorForServiceType(service.type))
                                .clipShape(Circle())
                                .shadow(radius: 5)
                        }
                    }
                }
            }
            .ignoresSafeArea()
            
            VStack {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Nearby Emergency Services")
                            .font(.headline)
                        Text("\(emergencyServices.count) locations found")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(15)
                .shadow(radius: 5)
                .padding()
                
                Spacer()
                
                if let service = selectedService {
                    ServiceDetailCard(service: service) {
                        selectedService = nil
                    }
                    .transition(.move(edge: .bottom))
                } else {
                    ServiceListCard(services: emergencyServices) { service in
                        selectedService = service
                    }
                }
            }
        }
    }
    
    func iconForServiceType(_ type: String) -> String {
        switch type {
        case "Hospital": return "cross.fill"
        case "Fire Station": return "flame.fill"
        case "Police": return "shield.fill"
        default: return "mappin.circle.fill"
        }
    }
    
    func colorForServiceType(_ type: String) -> Color {
        switch type {
        case "Hospital": return .red
        case "Fire Station": return .orange
        case "Police": return .blue
        default: return .gray
        }
    }
}

struct ServiceListCard: View {
    let services: [EmergencyService]
    let onSelect: (EmergencyService) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Emergency Services")
                .font(.headline)
            
            ForEach(services) { service in
                Button(action: {
                    onSelect(service)
                }) {
                    HStack {
                        Image(systemName: iconForType(service.type))
                            .foregroundColor(colorForType(service.type))
                            .font(.title2)
                            .frame(width: 40)
                        
                        VStack(alignment: .leading, spacing: 3) {
                            Text(service.name)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                            Text(service.type)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Text(service.distance)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(radius: 10)
        .padding()
    }
    
    func iconForType(_ type: String) -> String {
        switch type {
        case "Hospital": return "cross.fill"
        case "Fire Station": return "flame.fill"
        case "Police": return "shield.fill"
        default: return "mappin.circle.fill"
        }
    }
    
    func colorForType(_ type: String) -> Color {
        switch type {
        case "Hospital": return .red
        case "Fire Station": return .orange
        case "Police": return .blue
        default: return .gray
        }
    }
}

struct ServiceDetailCard: View {
    let service: EmergencyService
    let onDismiss: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text(service.name)
                    .font(.title3)
                    .fontWeight(.bold)
                
                Spacer()
                
                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                        .font(.title2)
                }
            }
            
            HStack {
                Image(systemName: iconForType(service.type))
                    .foregroundColor(colorForType(service.type))
                Text(service.type)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text(service.distance)
                    .foregroundColor(.secondary)
            }
            
            Button(action: {
                if let url = URL(string: "tel://\(service.phone)") {
                    UIApplication.shared.open(url)
                }
            }) {
                HStack {
                    Image(systemName: "phone.fill")
                    Text("Call \(service.phone)")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .cornerRadius(12)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(radius: 10)
        .padding()
    }
    
    func iconForType(_ type: String) -> String {
        switch type {
        case "Hospital": return "cross.fill"
        case "Fire Station": return "flame.fill"
        case "Police": return "shield.fill"
        default: return "mappin.circle.fill"
        }
    }
    
    func colorForType(_ type: String) -> Color {
        switch type {
        case "Hospital": return .red
        case "Fire Station": return .orange
        case "Police": return .blue
        default: return .gray
        }
    }
}

#Preview {
    MapView()
}
