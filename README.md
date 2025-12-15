# BudgetBuddy

A beautiful and intuitive Flutter mobile application for tracking daily expenses and managing your budget effectively. Monitor your spending habits, visualize expense trends, and gain insights into your financial behavior with our comprehensive analytics dashboard.

## 📱 Features

- **Expense Tracking**: Easily add, categorize, and manage your daily expenses
- **Analytics Dashboard**: View comprehensive spending analytics with visual charts
- **Category-based Tracking**: Organize expenses by categories with pie charts and summaries
- **Weekly Trends**: Track your spending patterns over time with trend charts
- **Monthly Insights**: Monitor monthly spending trends and budgets
- **Persistent Storage**: All your data is securely stored locally on your device
- **Modern UI**: Beautiful glass-morphism design with smooth animations
- **Cross-platform**: Works seamlessly on Android, iOS, web, and desktop platforms

## 🎯 Getting Started

### Prerequisites

- **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install) (version 3.0 or higher)
- **Dart SDK**: Comes with Flutter
- **Git**: [Install Git](https://git-scm.com/book/en/v2/Getting-Started-Installing-Git)
- **Android Studio** (for Android development) or **Xcode** (for iOS development)

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/bagatata05/budgetbuddy.git
   cd budgetbuddy
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   # For Android/iOS
   flutter run

   # For specific platform
   flutter run -d android
   flutter run -d ios

   # For web
   flutter run -d web

   # For desktop (Windows/macOS/Linux)
   flutter run -d windows
   flutter run -d macos
   flutter run -d linux
   ```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── expense.dart         # Expense model
│   ├── daily_spending.dart  # Daily spending model
│   └── transaction.g.dart   # Generated transaction model
├── providers/               # State management (Provider package)
│   └── expense_provider.dart
├── screens/                 # UI screens
│   ├── home_screen.dart
│   ├── expenses_screen.dart
│   ├── add_expense_screen.dart
│   ├── analytics_screen.dart
│   ├── splash_screen.dart
│   └── shell.dart
├── services/                # Business logic & services
│   └── storage_service.dart # Local data persistence
├── theme/                   # App theming
│   └── app_theme.dart
└── widgets/                 # Reusable UI components
    ├── glass_card.dart
    ├── expense_list_item.dart
    ├── category_pie_chart.dart
    ├── weekly_bar_chart.dart
    ├── monthly_trend_chart.dart
    └── ...
```

## 🛠️ Technology Stack

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Provider
- **Local Storage**: SharedPreferences / SQLite
- **Charts**: Flutter charts libraries
- **UI Pattern**: Clean Architecture with separation of concerns

## 📦 Dependencies

Key dependencies used in this project:

- `provider`: State management
- `go_router`: Navigation and routing
- `flutter_charts`: Data visualization
- `shared_preferences`: Local data persistence

See `pubspec.yaml` for the complete list of dependencies.

## 🚀 Building for Production

### Android
```bash
flutter build apk          # Build APK
flutter build appbundle    # Build App Bundle (for Google Play)
```

### iOS
```bash
flutter build ios          # Build for iOS
flutter build ipa          # Build IPA for TestFlight
```

### Web
```bash
flutter build web          # Build for web
```

### Desktop
```bash
flutter build windows      # Build for Windows
flutter build macos        # Build for macOS
flutter build linux        # Build for Linux
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## 📝 Development Workflow

1. Create a feature branch: `git checkout -b feature/your-feature-name`
2. Make your changes and commit: `git commit -m "Add your feature"`
3. Push to branch: `git push origin feature/your-feature-name`
4. Open a Pull Request

## 🔧 Troubleshooting

### Common Issues

**Issue**: "Flutter command not found"
- **Solution**: Ensure Flutter is added to your PATH. Check [Flutter installation guide](https://docs.flutter.dev/get-started/install).

**Issue**: "Device not found"
- **Solution**: Connect your device and run `flutter devices` to see available devices.

**Issue**: "Dependency conflicts"
- **Solution**: Run `flutter pub upgrade` or `flutter pub get --no-offline`.

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Provider Package](https://pub.dev/packages/provider)

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Contributors

- Your Name (@bagatata05)

## 💬 Support

For support, email naphiera@gmail.com or open an issue on GitHub.

---

**Made with ❤️ using Flutter**
