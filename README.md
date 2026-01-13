# SmartAid - Emergency Assistance iOS App

A SwiftUI-based emergency assistance application for iOS that provides quick access to emergency services and step-by-step guidance for various emergency situations.

## 📱 Features

- **Emergency SOS**: One-tap emergency call with countdown timer
- **Emergency Categories**: Medical, Fire, Police, Accident, Natural Disaster, and more
- **Step-by-Step Instructions**: Detailed guidance for handling emergencies
- **Emergency Contacts**: Manage personal emergency contacts
- **Map View**: View nearby emergency services (hospitals, fire stations, police)
- **User Profile**: Medical information and personal settings

## 🛠 Technical Specifications

- **Language**: Swift
- **Framework**: SwiftUI
- **Minimum iOS Version**: iOS 16.0
- **Architecture**: MVVM (Model-View-ViewModel)
- **Dependencies**: None (Pure SwiftUI + MapKit)

## 📂 Project Structure

```
SmartAid/
├── SmartAid.xcodeproj/
│   └── project.pbxproj
└── SmartAid/
    ├── SmartAidApp.swift          # App entry point
    ├── Emergency.swift             # Data models
    ├── EmergencyViewModel.swift    # MVVM ViewModel
    ├── emergencies.json            # Mock emergency data
    ├── SplashView.swift           # Splash screen
    ├── OnboardingView.swift       # Onboarding carousel
    ├── LoginView.swift            # Login screen
    ├── SignupView.swift           # Signup screen
    ├── HomeView.swift             # Main dashboard
    ├── SOSView.swift              # Emergency SOS screen
    ├── EmergencyDetailView.swift  # Emergency instructions
    ├── MapView.swift              # Map with emergency services
    └── ProfileView.swift          # User profile & settings
```

## 🚀 Getting Started

### Prerequisites

- macOS with Xcode 15.0 or later
- iOS Simulator or physical iOS device running iOS 16.0+

### Installation

1. **Open the project in Xcode**:
   ```bash
   cd /Users/rcalab/Desktop/Aid/SmartAid
   open SmartAid.xcodeproj
   ```

2. **Select a simulator or device**:
   - In Xcode, select a target device from the scheme selector
   - Recommended: iPhone 15 or iPhone 15 Pro

3. **Build and run**:
   - Press `Cmd + R` or click the Run button
   - The app will build and launch in the simulator

### Alternative: Command Line Build

```bash
# Build the project
xcodebuild -project SmartAid.xcodeproj -scheme SmartAid -destination 'platform=iOS Simulator,name=iPhone 15' build

# Run in simulator
open -a Simulator
xcodebuild -project SmartAid.xcodeproj -scheme SmartAid -destination 'platform=iOS Simulator,name=iPhone 15' run
```

## 📖 User Flow

1. **Splash Screen** → Animated logo and app name
2. **Onboarding** → 3-slide introduction to app features
3. **Login/Signup** → Authentication screens (UI only, no real auth)
4. **Home Dashboard** → Emergency categories and SOS button
5. **Emergency Details** → Step-by-step instructions for selected emergency
6. **SOS Flow** → 5-second countdown → Emergency call (tel://112)
7. **Map** → View nearby emergency services
8. **Profile** → Manage emergency contacts and medical info

## 🎨 Design Highlights

- **Red Emergency Theme**: Prominent red color for emergency actions
- **Pulsing SOS Button**: Animated emergency button with visual feedback
- **Category Cards**: Grid layout with SF Symbols icons
- **Custom Tab Bar**: Bottom navigation for Home, Map, and Profile
- **Smooth Animations**: Transitions and countdown animations

## ⚠️ Important Notes

### Demo/MVP Limitations

- **No Real Authentication**: Login/Signup screens are UI-only
- **No Backend**: All data is local and offline
- **Mock Data**: Emergency contacts and services use placeholder data
- **Static Map**: Map shows static locations, no live tracking
- **Emergency Call**: Uses `tel://112` URL scheme (works on real devices)

### Emergency Call Feature

The SOS button initiates a real phone call to emergency services (112) using:
```swift
UIApplication.shared.open(URL(string: "tel://112")!)
```

**Note**: This will show an alert in the iOS Simulator but will actually dial on a physical device.

## 📝 Data Models

### Emergency
- Categories: Medical, Fire, Police, Accident, Natural Disaster, Other
- Contains: Steps, warnings, description, icon

### EmergencyContact
- Name, phone number, relationship
- Add/remove functionality in Profile

### EmergencyService
- Nearby hospitals, fire stations, police stations
- Distance, phone, location coordinates

## 🔧 Customization

### Adding New Emergency Categories

1. Add new case to `EmergencyCategory` enum in `Emergency.swift`
2. Add corresponding data to `emergencies.json`
3. Update icon and color mappings

### Modifying Emergency Instructions

Edit `emergencies.json` to update:
- Steps (what to do)
- Warnings (what NOT to do)
- Descriptions

### Changing Emergency Number

Update the phone number in:
- `EmergencyViewModel.swift` → `callEmergency()` method
- `EmergencyDetailView.swift` → Call button action

## 🎯 Future Enhancements (Not Implemented)

- Real authentication with backend
- Live location tracking
- Push notifications for emergency alerts
- Multi-language support
- Offline maps caching
- Integration with health data
- Real-time emergency service availability

## 📄 License

This is a demo/MVP project for educational purposes.

## 👨‍💻 Author

Created as a SwiftUI iOS emergency assistance app demo.

---

**Emergency Services Number**: 112 (European Emergency Number)
*Adjust for your region: 911 (US), 999 (UK), etc.*
