# Sales Bets - No-Loss Betting Platform

A Flutter-based mobile application that revolutionizes the betting experience by implementing a "no-loss" wallet system, where users can place bets without the risk of losing their stake.

## Features

### 🎯 Core Features
- **No-Loss Betting System**: Users never lose their stake - unsuccessful bets are refunded
- **Multiple Authentication**: Email/password and Google Sign-In support
- **Real-time Betting**: Live challenges and instant bet resolution
- **User Dashboard**: Comprehensive stats and betting history
- **Team & Athlete Profiles**: Follow your favorite teams and athletes
- **Live Streaming**: Watch events with integrated chat overlay
- **Dark/Light Mode**: Modern UI with theme switching

### 🏆 Betting System
- **Challenge-based Betting**: Place bets on specific sports challenges
- **Multiple Bet Types**: Support for various sports metrics and outcomes
- **Instant Resolution**: Automatic bet resolution based on real-time data
- **Credit System**: Virtual credits for betting (no real money involved)

### 📱 User Experience
- **Smooth Onboarding**: Animated onboarding flow for new users
- **Intuitive Navigation**: Bottom navigation with clear sections
- **Responsive Design**: Works seamlessly across different screen sizes
- **Modern UI/UX**: Clean, modern interface with smooth animations

## Technology Stack

### Frontend
- **Flutter**: Cross-platform mobile development framework
- **GetX**: State management and navigation
- **Material Design**: Google's design system
- **Lottie**: High-quality animations

### Backend & Services
- **Firebase**: Backend-as-a-Service platform
  - **Firebase Authentication**: User authentication
  - **Cloud Firestore**: NoSQL database
  - **Firebase Storage**: File storage for images and media

### Dependencies
- State Management: `get`
- Firebase Integration: `firebase_core`, `firebase_auth`, `cloud_firestore`
- UI Components: `lottie`, `flutter_svg`, `cached_network_image`
- Utilities: `shared_preferences`, `intl`, `uuid`

## Project Structure

```
lib/
├── app/
│   ├── controllers/     # GetX controllers for state management
│   ├── models/         # Data models and business logic
│   ├── services/       # Firebase and external service integrations
│   ├── views/          # UI screens and widgets
│   │   ├── auth/       # Authentication screens
│   │   ├── home/       # Home and dashboard screens
│   │   ├── betting/    # Betting-related screens
│   │   ├── profile/    # User profile screens
│   │   ├── onboarding/ # Onboarding flow
│   │   └── teams/      # Team and athlete screens
│   ├── widgets/        # Reusable UI components
│   ├── utils/          # Utility functions and helpers
│   ├── routes/         # Navigation and routing
│   ├── constants/      # App constants and configurations
│   └── theme/          # Theme and styling
├── firebase_options.dart # Firebase configuration
└── main.dart            # App entry point
```

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- Firebase account and project setup

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_sales_application
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a new Firebase project
   - Enable Authentication (Email/Password and Google Sign-In)
   - Set up Firestore database
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories

4. **Run the app**
   ```bash
   flutter run
   ```

### Firebase Setup

1. **Authentication**
   - Enable Email/Password authentication
   - Enable Google Sign-In
   - Configure OAuth consent screen

2. **Firestore Database**
   - Create collections for users, teams, athletes, challenges, and bets
   - Set up appropriate security rules

3. **Storage**
   - Create storage bucket for user avatars and team logos
   - Configure storage security rules

## Key Features Implementation

### No-Loss Betting System
The app implements a unique "no-loss" betting system where:
- Users stake credits on challenges
- Successful bets earn additional credits
- Unsuccessful bets refund the original stake
- This creates a risk-free betting environment

### Real-time Updates
- Live challenge updates using Firestore real-time listeners
- Instant bet resolution and credit updates
- Real-time streaming with chat integration

### User Engagement
- Achievement system for user milestones
- Following system for teams and athletes
- Social features and community building

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, email support@salesbets.com or join our Discord community.

---

**Built with ❤️ using Flutter and Firebase**
