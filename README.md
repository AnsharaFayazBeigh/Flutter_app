# Meditation App

A minimalist Flutter meditation app featuring guided breathing exercises and ambient soundscapes for stress relief and mindfulness practice.

## Features

- **Guided Breathing Animation** - Pulsating circle with 8-second breathing cycles (4s in, 4s out)
- **Session Timer** - Real-time meditation duration tracking
- **Ambient Sounds** - Ocean waves and rain soundscapes with seamless looping
- **Elegant UI** - Dark theme with golden accents for a calming experience
- **Simple & Intuitive** - Tap to start, no complex menus or settings

<img width="1497" height="895" alt="image" src="https://github.com/user-attachments/assets/711fd8ae-b79b-4d2f-87e4-ffd52b845a80" />

## Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (2.19 or higher)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/meditation_app.git
cd meditation_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

### Build APK
```bash
flutter build apk --release
```

The APK will be available at `build/app/outputs/flutter-apk/app-release.apk`

## Assets Required

Make sure you have the following assets in your project:
```
assets/
  ├── sounds/
  │   ├── ocean.mp3
  │   └── rain.mp3
  └── images/
      └── meditation_logo.png
```

## Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  audioplayers: ^5.0.0
```

## Design

- **Color Scheme**: Dark background with golden accents (#D4AF37)
- **Animation**: Smooth breathing cycles with radial gradient effects
- **Typography**: Light-weight fonts with generous letter spacing

## Technical Implementation

- **State Management**: StatefulWidget with setState()
- **Animations**: AnimationController with CurvedAnimation
- **Audio**: audioplayers package with looping capability
- **Timer**: Timer.periodic for session tracking

## Learning Outcomes

This project demonstrates:
- Flutter widget lifecycle and state management
- Animation controllers and visual effects
- Audio integration in mobile apps
- Responsive UI design principles
- Material Design implementation

## Future Enhancements

- Additional soundscapes (forest, fireplace, binaural beats)
- Multiple breathing patterns (Box breathing, 4-7-8 technique)
- Progress tracking and statistics
- Custom timer presets
- Daily meditation reminders
- Theme customization options

## Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Flutter community for excellent documentation
- Material Design guidelines for UI inspiration
- Open-source contributors

---

Star this repo if you find it helpful!



