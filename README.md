# Pinterest Clone - Flutter App

A fully functional Pinterest clone built with Flutter, featuring a modern UI/UX design that closely mimics the official Pinterest app.

## 📱 Features

### Core Features
- **Home Feed**: Masonry grid layout with infinite scroll
- **Search**: Full-text search with trending banners and category discovery
- **Create**: Pin creation with gallery access and permissions
- **Messages**: Chat interface with conversation list
- **Profile**: User profile with saved pins, boards, and filters

### UI/UX Highlights
- **Welcome Screen**: Animated image grid with 6 images and smooth transitions
- **Bottom-to-top Navigation**: Smooth slide animation when navigating to home
- **Haptic Feedback**: Throughout the app for better user experience
- **Dark Mode Support**: Full dark/light theme support
- **Responsive Design**: Adapts to different screen sizes

### Technical Features
- **State Management**: Riverpod for efficient state management
- **Navigation**: GoRouter for declarative routing
- **Image Caching**: Cached network images for better performance
- **Authentication**: Clerk integration for secure authentication
- **Permissions**: Camera and gallery access handling

## 🛠️ Tech Stack

- **Framework**: Flutter 3.9.2+
- **State Management**: Riverpod 2.5.1
- **Navigation**: GoRouter 14.6.2
- **Authentication**: Clerk Flutter 0.0.7
- **Image Handling**: Cached Network Image 3.3.1
- **UI Components**: 
  - Flutter Staggered Grid View
  - Google Fonts
  - Font Awesome Icons
  - Shimmer Effects

## 📦 Installation

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Git

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/pinterest-clone.git
   cd pinterest-clone
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🏗️ Build

### Android APK
```bash
flutter build apk --release
```
The APK will be available at: `build/app/outputs/flutter-apk/app-release.apk`

### iOS
```bash
flutter build ios --release
```

## 📂 Project Structure

```
lib/
├── core/
│   ├── router/          # App routing configuration
│   ├── services/        # Authentication and other services
│   └── theme/           # App theme and styling
├── features/
│   ├── auth/            # Authentication screens
│   ├── home/            # Home feed
│   ├── search/          # Search functionality
│   ├── create/          # Pin creation
│   ├── messages/        # Chat/messaging
│   ├── profile/         # User profile
│   └── common/          # Shared widgets
└── main.dart            # App entry point
```

## 🎨 Screenshots

### Welcome Screen
- Animated image grid with 6 images
- Smooth fade-in and slide-up animations
- Google sign-in integration

### Home Screen
- Masonry grid layout
- Infinite scroll
- Pull-to-refresh with custom loader
- Bottom-to-top navigation animation

### Search Screen
- Trending banner carousel
- Featured boards
- Category discovery grid
- Camera search integration

### Profile Screen
- User stats (followers, following)
- Saved pins with filters
- Board management
- Settings access

## 🔑 Key Implementations

### 1. Welcome Screen Image Grid
- 6 strategically positioned images with overflow effects
- Zoom animations on each image
- Responsive layout that adapts to screen size

### 2. Home Screen Transitions
- Custom slide transition from bottom to top
- Smooth easeOutCubic curve animation
- Integrated with GoRouter

### 3. Gallery Permissions
- Permission handler integration
- User-friendly permission request UI
- Graceful fallback handling

### 4. Profile Filters
- Default "All Pins" view
- Favorites filter
- Smooth tab transitions

## 🚀 Future Enhancements

- [ ] Video pin support
- [ ] Board creation and management
- [ ] Advanced search filters
- [ ] Social features (comments, likes)
- [ ] Push notifications
- [ ] Offline mode

## 📄 License

This project is created for educational purposes.

## 👨‍💻 Developer

Developed by [Your Name]

## 🙏 Acknowledgments

- Pinterest for the design inspiration
- Flutter team for the amazing framework
- Open source community for the packages used
