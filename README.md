# Notes App 📝

A clean and responsive Flutter notes application that works seamlessly across all platforms and screen sizes.

**Developed by: Osama Elkayyal**

## Screenshots 📱

<div align="center">
  <img src="assets/icon/icon.jpg" alt="App Icon" width="100"/>
  
  ### App Icon
  *Beautiful and clean app icon design*
</div>

### Coming Soon 📸
- Login Screen Screenshot
- Home Screen with Notes
- Add/Edit Note Screen
- Folders Management Screen
- Responsive Design Examples

## Download 📥

### Ready to try the app? Download the latest version!

**🤖 Android APK**: [OS-Notes-v1.0.0.apk]([releases/OS-Notes-v1.0.0.apk](https://github.com/Osama7amed04/OS-Notes/raw/main/releases/OS-Notes-v1.0.0.apk))
- **Version**: 1.0.0
- **Size**: ~22 MB
- **Requirements**: Android 5.0+ (API 21)

📁 More releases and installation instructions available in the [releases](releases/) folder.

## Features ✨

- **Responsive Design**: Adapts beautifully to different screen sizes (mobile, tablet, desktop)
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Clean Architecture**: Well-organized code structure with separation of concerns
- **Material Design 3**: Modern UI following Google's latest design guidelines
- **Local Database**: SQLite database for offline storage
- **State Management**: Provider pattern for efficient state management
- **Folder Organization**: Organize notes into colorful folders
- **User Authentication**: Secure login system with email and password
- **Note Management**: Create, edit, delete, and search notes with color customization
- **UI Settings**: Customizable user interface preferences

## Project Structure 🏗️

```
lib/
├── main.dart                    # App entry point
├── core/                        # Core utilities and themes
│   ├── app_theme.dart          # App theming configuration
│   ├── colors.dart             # Color definitions
│   └── widgets/                # Shared widgets
│       └── app_note_card.dart  # Note card component
├── models/                      # Data models
│   ├── note_model.dart         # Note data model
│   └── folder_model.dart       # Folder data model
├── database/                    # Database layer
│   └── database_helper.dart    # SQLite database helper
├── providers/                   # State management
│   ├── note_provider.dart      # Notes state management
│   ├── folder_provider.dart    # Folders state management
│   ├── theme_provider.dart     # Theme state management
│   └── ui_settings_provider.dart # UI settings state management
└── screens/                     # UI screens
    ├── splash_screen.dart      # Splash/loading screen
    ├── login_screen.dart       # User authentication screen
    ├── home_screen.dart        # Main notes display screen
    ├── add_note_screen.dart    # Add/edit note screen
    └── folders_screen.dart     # Folder management screen
```

## Getting Started 🚀

### Prerequisites

- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio or VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Osama7amed04/OS-Notes.git
cd OS-Notes
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
# For development
flutter run

# For specific platforms
flutter run -d chrome        # Web
flutter run -d windows       # Windows
flutter run -d android       # Android
flutter run -d ios           # iOS (macOS required)
```

### Building for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle (recommended for Play Store)
flutter build appbundle --release

# Web
flutter build web --release

# Windows
flutter build windows --release

# iOS (macOS required)
flutter build ios --release
```

## Key Features 🎯

### Note Management
- Create and edit rich text notes
- Delete notes with confirmation
- Color-coded notes for better organization
- Search functionality across all notes
- Sort notes by creation date

### Folder Organization
- Create custom folders with unique colors
- Organize notes into specific folders
- Edit and delete folders
- Unfiled notes category for loose notes

### User Experience
- Secure login with email/password
- Persistent login state
- Customizable UI settings
- Responsive design for all screen sizes
- Smooth animations and transitions

## Responsive Design 📱💻

The app automatically adapts its layout based on screen size:

- **Mobile (< 600px)**: Single column layout with optimized touch targets
- **Tablet (600px - 1200px)**: Grid layout for better space utilization
- **Desktop (> 1200px)**: Multi-column layout with enhanced navigation

## Dependencies 📦

```yaml
dependencies:
  flutter: sdk
  provider: ^6.0.5          # State management pattern
  sqflite: ^2.3.3           # Local SQLite database
  shared_preferences: ^2.5.3 # Local preferences storage
  path: ^1.9.0              # Path manipulation utilities
  cupertino_icons: ^1.0.8   # iOS-style icons

dev_dependencies:
  flutter_test: sdk
  flutter_lints: ^4.0.0     # Dart code linting rules
```

## How to Use 📖

1. **First Launch**: Enter your email and password to create an account
2. **Create Notes**: Tap the + button to add a new note
3. **Organize with Folders**: Use the folders screen to organize your notes
4. **Customize Colors**: Choose different colors for notes and folders
5. **Search**: Use the search bar to quickly find your notes
6. **Edit**: Tap any note to edit its content

## Architecture 🏛️

The app follows a clean architecture pattern:

- **Models**: Data structures for notes and folders
- **Providers**: State management using the Provider pattern
- **Database**: SQLite for local data persistence
- **Screens**: UI components organized by functionality
- **Core**: Shared utilities, themes, and widgets

## Contributing 🤝

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Changelog 📋

See [CHANGELOG.md](CHANGELOG.md) for a detailed list of changes and updates.

### Latest Version (1.0.0)
- ✅ Complete notes app with folder organization
- ✅ Clean project structure with organized folders
- ✅ Responsive design for all screen sizes  
- ✅ User authentication system
- ✅ SQLite database for local storage
- ✅ Material Design 3 UI
- ✅ Color-coded folders and notes
- ✅ Search functionality
- ✅ Customizable UI settings

## Developer 👨‍💻

**Osama Elkayyal**
- 🚀 Passionate Flutter Developer
- 🎯 Focus on clean code and exceptional user experience
- 💻 Expertise in cross-platform mobile development
- 📱 Specializing in responsive and modern UI/UX design

### Connect with me:
- GitHub: [@Osama7amed04](https://github.com/Osama7amed04)
- Repository: [OS-Notes](https://github.com/Osama7amed04/OS-Notes)

## License 📄

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Security 🔒

Please see our [Security Policy](SECURITY.md) for reporting vulnerabilities and security best practices.

## Support 💬

If you have any questions or need help:
- 📋 Open an issue on GitHub
- 📧 Contact the developer: Osama Elkayyal
- 📚 Check the documentation and contributing guidelines

---

Made with ❤️ using Flutter by **Osama Elkayyal**
