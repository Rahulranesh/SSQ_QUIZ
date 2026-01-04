# 📱 Offline Quiz Application

A Flutter mobile application that enforces offline mode during quiz-taking. Users can only attend quizzes when all network connections (mobile data, Wi-Fi, hotspot) are turned OFF.

> **Note:** This app does NOT have an admin panel. Questions are hardcoded in the codebase. See [HOW_TO_UPDATE_QUESTIONS.md](HOW_TO_UPDATE_QUESTIONS.md) for instructions on updating questions and building new APKs.

## 🎯 Features

### 🔐 Network Restriction (Mandatory)
- **Network Detection**: Automatically detects:
  - Mobile Data
  - Wi-Fi
  - Ethernet/Hotspot
  - VPN
  - Other connections
- **Quiz Access Control**: 
  - Blocks quiz start if any network is active
  - Real-time monitoring during quiz
  - Auto-locks quiz if internet turns ON mid-quiz
- **App Lifecycle Monitoring**: Rechecks network status when app resumes
- **User-Friendly Messages**: Clear instructions on which connections to disable

### 📝 Quiz Features
- **Single Question Display**: One question at a time with clean UI
- **Multiple Choice**: 4 options per question (A, B, C, D)
- **Single Selection**: Only one answer can be selected per question
- **Backward Navigation**: Navigate back to previous questions and change answers
- **Answer Validation**: Automatic validation against correct answers
- **Progress Tracking**: Visual progress indicator
- **Timer**: Tracks time taken for each quiz attempt
- **Prevention of Re-attempts**: Users cannot retake completed quizzes

### 📊 Result Handling
- **Score Display**:
  - Total score (correct/total)
  - Positive feedback messages based on performance
  - Time taken
- **Detailed Review**:
  - All questions with user's answers
  - Correct answers highlighted
  - Explanations for each question
  - Color-coded feedback (green for correct, red for wrong)
- **Result Storage**: All results saved locally
- **No Re-attempt**: Once completed, quiz cannot be retaken

### 🧠 Data Handling
- **Offline-First Architecture**: Works completely offline
- **Local Storage**: Uses Hive for fast, lightweight local database
- **Data Persistence**: Questions, sessions, and results stored locally
- **Hardcoded Questions**: Questions defined in `lib/services/storage_service.dart`
- **Sample Data**: Pre-loaded with 10 general knowledge questions (customizable)

### 🎨 Dark Theme
- **Enforced Dark Mode**: Light theme disabled completely
- **Color Palette**:
  - Background: Near-black (#0D0D0D)
  - Cards: Dark grey (#1A1A1A)
  - Primary: Indigo (#6366F1)
  - Secondary: Teal (#14B8A6)
  - Success: Green (#10B981)
  - Error: Red (#EF4444)
- **High Contrast**: Optimized for readability in dark environments

## 🚀 Installation & Setup

### Prerequisites
- Flutter SDK 3.9 or higher
- Dart SDK 3.9 or higher
- Android Studio / Xcode (for mobile deployment)

### Installation Steps

1. **Navigate to the project**:
   ```bash
   cd /home/ranesh/Desktop/ssq/ssq
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

## 📖 Usage Guide

### For Users

1. **Launch App**: Open the Offline Quiz App
2. **Check Network Status**: 
   - Red card = Network detected (cannot start quiz)
   - Green card = Offline mode (ready for quiz)
3. **Turn Off Networks**: Disable Mobile Data, Wi-Fi, Hotspot, VPN
4. **Start Quiz**: Select a quiz session and click "Start Quiz"
5. **Answer Questions**: 
   - Select one answer per question
   - Navigate back/forward to change answers
   - Review all answers before submission
6. **View Results**: See your score, feedback, and review answers with explanations

### For Updating Questions

See [HOW_TO_UPDATE_QUESTIONS.md](HOW_TO_UPDATE_QUESTIONS.md) for detailed instructions on:
- Editing questions in the codebase
- Building new APK with updated questions
- Clearing old data for fresh quiz sessions
- Distributing to users

## 🏗️ Architecture

### Technology Stack
- **Framework**: Flutter 3.9+
- **Language**: Dart 3.9+
- **State Management**: Provider
- **Local Database**: Hive + Hive Flutter
- **Network Detection**: connectivity_plus
- **Persistent Storage**: shared_preferences

### Project Structure
```
lib/
├── models/          # Data models (Question, QuizSession, QuizResult)
├── services/        # Business logic (NetworkService, StorageService)
├── screens/         # UI screens (Home, Quiz, Result)
└── main.dart        # App entry point
```

## ✅ Acceptance Criteria

- ✅ Quiz cannot start if internet is ON
- ✅ Real-time network monitoring during quiz
- ✅ Auto-locks quiz if network turns ON
- ✅ Correct answers validated accurately
- ✅ Works fully offline
- ✅ Questions hardcoded in codebase for easy updates
- ✅ Multiple users can use the same app version
- ✅ Clean, dark-themed UI
- ✅ Backward navigation with answer preservation
- ✅ Prevention of re-attempts
- ✅ Positive feedback based on performance

## 🐛 Troubleshooting

### Build Runner Issues
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Network Detection Not Working
- Ensure permissions are granted in device settings
- Restart the app

### Old Questions Still Showing After Update
- Clear app data manually: Settings → Apps → SSQ → Storage → Clear Data
- Or add temporary clear code as described in HOW_TO_UPDATE_QUESTIONS.md

## 📞 Support

For issues, check the Troubleshooting section or Flutter documentation.

---

**Note**: This app detects network connectivity but does not force-disable it. Users must manually disable networks to proceed with the quiz.
