# Lunara - AI-Powered Women's Health Platform

Lunara is a comprehensive Flutter mobile application designed to help women track their menstrual cycles, monitor symptoms, and receive AI-powered early detection insights for PCOS, ovarian cysts, and endometriosis.

## Features

### Core Modules

- **Onboarding & Profile Setup**: Collect age, menstrual history, reproductive goals, and health background
- **Cycle & Symptom Tracker**: Interactive calendar with daily logs for cramps, discharge, mood, sleep, acne, hair growth, and sexual health
- **AI Risk Assessment Engine**: Calculates risk scores for PCOS, cysts, and endometriosis based on symptom trends
- **Educational Hub**: Articles, videos, and audio lessons on women's reproductive health
- **Telehealth & Community**: Connect with nearby gynecologists and verified peer support groups
- **Notifications**: Reminders for period tracking, medical follow-ups, and symptom updates

### UI/UX Features

- **Feminine Design**: Soft pinks, lavender, and cream color palette
- **Material 3**: Modern design with rounded cards and minimalistic icons
- **Lottie Animations**: Empathetic and smooth transitions
- **Poppins Font**: Clean and readable typography
- **Responsive Layout**: Optimized for mobile devices

### Technical Stack

- **Frontend**: Flutter with Material 3
- **State Management**: Riverpod/Provider
- **Navigation**: GoRouter
- **Local Database**: Hive for offline storage
- **Authentication**: Firebase Auth (planned)
- **Notifications**: Flutter Local Notifications
- **Calendar**: Table Calendar
- **Charts**: FL Chart

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/your-username/lunara.git
cd lunara
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate code for Hive adapters:
```bash
flutter packages pub run build_runner build
```

4. Run the application:
```bash
flutter run
```

### Project Structure

```
lib/
├── core/
│   ├── theme/
│   │   └── app_theme.dart
│   ├── router/
│   │   └── app_router.dart
│   ├── services/
│   │   ├── database_service.dart
│   │   └── notification_service.dart
│   └── widgets/
│       ├── custom_text_field.dart
│       ├── custom_dropdown.dart
│       ├── custom_checkbox_list.dart
│       ├── health_summary_card.dart
│       ├── quick_action_card.dart
│       └── cycle_status_card.dart
├── features/
│   ├── onboarding/
│   │   └── screens/
│   ├── home/
│   │   └── screens/
│   ├── cycle_tracker/
│   │   ├── models/
│   │   ├── providers/
│   │   └── screens/
│   ├── risk_assessment/
│   │   ├── models/
│   │   ├── providers/
│   │   └── screens/
│   ├── education/
│   │   └── screens/
│   ├── telehealth/
│   │   └── screens/
│   ├── profile/
│   │   ├── models/
│   │   ├── providers/
│   │   └── screens/
│   └── notifications/
│       └── screens/
└── main.dart
```

## Key Features Implementation

### 1. Onboarding Flow
- Welcome screens with Lottie animations
- Comprehensive profile setup
- Health condition and symptom collection
- Reproductive goal selection

### 2. Cycle Tracking
- Interactive calendar with Table Calendar
- Daily symptom logging
- Visual indicators for different cycle phases
- Historical data visualization

### 3. AI Risk Assessment
- Mock AI algorithm for risk calculation
- Weighted scoring based on symptoms and conditions
- Risk level indicators (Low/Medium/High)
- Personalized recommendations

### 4. Educational Hub
- Article and video content
- Community support groups
- Telehealth provider connections
- Emergency resources

### 5. Offline Support
- Local data storage with Hive
- Offline symptom logging
- Data synchronization when online

## Development Guidelines

### Code Style
- Follow Flutter/Dart conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain consistent indentation

### State Management
- Use Riverpod for state management
- Keep providers focused and single-purpose
- Use StateNotifier for complex state logic

### UI Components
- Create reusable widgets
- Follow Material 3 design principles
- Use consistent spacing and typography
- Implement proper error handling

## Future Enhancements

### Planned Features
- Voice input for symptom logging
- WhatsApp chatbot integration
- Hormonal trend graphs
- USSD companion for low-connectivity regions
- Real AI integration with backend services
- Multi-language support
- Advanced analytics dashboard

### Backend Integration
- Node.js + MongoDB backend
- Python-based AI microservice
- Firebase Authentication
- Real-time data synchronization
- Cloud storage for user data

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please contact:
- Email: support@lunara.app
- GitHub Issues: [Create an issue](https://github.com/your-username/lunara/issues)

## Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the design system
- Open source community for various packages
- Women's health advocates and medical professionals
