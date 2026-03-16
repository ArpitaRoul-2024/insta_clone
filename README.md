# Instagram Feed Clone - Flutter UI/UX Challenge

A pixel-perfect Instagram home feed replica built with Flutter, demonstrating advanced UI/UX implementations, clean architecture, and complex gesture interactions.

## 📱 Features

### UI/UX Implementation
- **Pixel-Perfect Replication**: Exact match of Instagram's home feed layout including:
    - Top bar with Instagram logo, notifications, and messages
    - Stories tray with viewed/live indicators and gradient rings
    - Complete post cards with all interactive elements

### Advanced Media Handling
- **Image Carousel**: Multi-image posts with smooth horizontal scrolling and synchronized dot indicators
- **Pinch-to-Zoom**: Full-screen zoom overlay with smooth animation that scales over UI and animates back on release
- **Double-tap Like**: Instagram-style double-tap to like posts with heart animation
- **Stateful Interactions**: Like and Save buttons with local state management
- **Custom Snackbars**: For unimplemented features (Comments, Share) with 2-second duration

### Technical Architecture
- **Clean Architecture**: Separation into models/, widgets/, providers/, and repositories/
- **Mock Data Layer**: PostRepository with simulated 1.5-second network delay
- **Loading States**: Shimmer effects for initial load and pagination
- **Infinite Scroll**: Lazy loading with automatic trigger when 2 posts away from bottom
- **Image Optimization**: cached_network_image for memory and disk caching
- **Error Handling**: Graceful fallbacks for network/image failures with retry options

## 🏗 Architecture & State Management

### State Management Choice: Provider

I chose **Provider** with **ChangeNotifier** for this project due to several key advantages:

1. **Simplicity & Familiarity**: Provider offers a straightforward API that's easy to understand and implement, making the codebase maintainable and accessible.

2. **Performance Optimization**:
    - Fine-grained rebuilds using `Consumer` widgets prevent unnecessary widget rebuilds
    - Only the widgets that depend on changed data are rebuilt
    - Efficient memory management with automatic disposal

3. **Separation of Concerns**:
    - `FeedProvider` manages all business logic and state
    - UI widgets remain stateless and purely presentational
    - Clear data flow with unidirectional pattern

4. **Testability**: Easy to mock and test with dependency injection

5. **Scalability**: Can easily scale to more complex state management (like BLoC) if needed, without major refactoring

### Folder Structure
```
lib/
├── main.dart
├── models/
│   ├── post.dart
│   ├── story.dart
│   └── user.dart
├── providers/
│   └── feed_provider.dart
├── repositories/
│   └── post_repository.dart
├── widgets/
│   ├── feed/
│   │   ├── feed_screen.dart
│   │   ├── app_bar.dart
│   │   ├── stories_tray.dart
│   │   ├── post_card.dart
│   │   ├── post_header.dart
│   │   ├── post_carousel.dart
│   │   └── post_actions.dart
│   ├── shared/
│   │   ├── shimmer_loading.dart
│   │   ├── error_widget.dart
│   │   └── custom_snackbar.dart
│   └── gestures/
│       └── pinch_zoom_image.dart
└── utils/
    └── constants.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- iOS Simulator / Android Emulator
- Git

### Installation Steps

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/instagram_feed_clone.git
cd instagram_feed_clone
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

### Platform-Specific Instructions

#### Android
```bash
flutter run
```
Or open in Android Studio and run from there.

#### iOS
```bash
cd ios
pod install
cd ..
flutter run
```

#### Web
```bash
flutter run -d chrome
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1           # State management
  cached_network_image: ^3.3.1 # Image caching
  photo_view: ^0.14.0         # Pinch-to-zoom functionality
  shimmer: ^3.0.0             # Loading shimmer effects
  infinite_scroll_pagination: ^5.1.1 # Pagination handling
  intl: ^0.19.0               # Date formatting
```

## 🎯 Key Implementation Details

### Pinch-to-Zoom
Implemented using `PhotoView` library with custom animation controller for smooth scale transitions. The zoom overlay appears on pinch gesture and animates back on release.

```dart
// PinchZoomImage widget handles gesture detection and zoom animation
PinchZoomImage(
  imageUrl: url,
  child: CachedNetworkImage(...),
)
```

### Infinite Scroll with Pagination
Uses `PagingController` with page request listener to load more posts when user scrolls near the bottom.

```dart
_pagingController.addPageRequestListener((pageKey) {
  _fetchPage(pageKey);
});
```

### Image Caching Strategy
- Network images are cached using `cached_network_image`
- Memory and disk caching for optimal performance
- Placeholder and error widgets for smooth UX

### Loading States
- **Initial Load**: Full-screen shimmer effect mimicking Instagram's loading state
- **Pagination**: Bottom loading indicator with centered spinner
- **Error States**: Retry widgets with user-friendly error messages

## 🎥 Demo Video
The drive link for demo video :https://drive.google.com/file/d/1cGZb5WAnqWlrySoqvWDwEPpqN-VIOPg_/view?usp=sharing
 - Shimmer loading state on app launch
- Smooth infinite scrolling through posts
- Pinch-to-zoom interaction on images
- Double-tap like with heart animation
- Like and Save toggle interactions
- Carousel navigation with dot indicators
- Error handling demonstration

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📝 Challenge Requirements Met

- ✅ Visual Fidelity: Exact padding, typography, and icon scaling
- ✅ Performance: Jank-free scrolling with proper image memory management
- ✅ Architecture: Clean separation with Provider state management
- ✅ Edge Cases: Loading states, error handling, and image fallbacks
- ✅ Gestures: Pinch-to-zoom and double-tap implemented
- ✅ Media: Carousel with dot indicators and smooth scrolling
- ✅ Data: Mock repository with simulated delay and pagination

## 🔮 Future Improvements

- Add story viewing screen with progress indicators
- Implement comment section with real data
- Add profile picture tap navigation
- Implement video posts with playback controls
- Add pull-to-refresh functionality
- Implement share sheet for posts
- Add dark mode support

## 🐛 Known Issues

- Stories are static (would connect to real API in production)
- Comments and Share features show snackbars (as per requirements)
- Limited to feed screen only (focus of the challenge)

## 📄 License

This project is created for demonstration purposes as part of a Flutter UI/UX challenge. All design rights belong to Instagram/Meta.

## 👨‍💻 Author

Your Name
- GitHub: https://github.com/ArpitaRoul-2024
- LinkedIn:https://www.linkedin.com/in/arpitaroul2024/

## 🙏 Acknowledgments

- Instagram for the design inspiration
- Flutter team for the amazing framework
- Package authors for their contributions

---

**Note**: This project focuses on quality over quantity, with deep attention to detail in pinch-to-zoom implementation and spacing, as per the challenge requirements.