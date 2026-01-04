# How to Update Questions and Build APK

This app no longer has an admin panel. All questions and quiz sessions are hardcoded in the codebase. Follow these steps to update questions and build a new APK.

---

## 📝 Step 1: Update Questions

Open the file: `lib/services/storage_service.dart`

Find the `initializeSampleData()` method (around line 65) and modify the questions:

```dart
final sampleQuestions = [
  Question(
    id: 'q1', // Unique ID for each question
    questionText: 'Your question text here?',
    options: ['Option A', 'Option B', 'Option C', 'Option D'],
    correctAnswerIndex: 0, // Index of correct option (0=A, 1=B, 2=C, 3=D)
    explanation: 'Explanation why this is the correct answer.',
  ),
  // Add more questions...
];
```

### Question Structure:
- **id**: Unique identifier (e.g., 'q1', 'q2', 'q3')
- **questionText**: The question to display
- **options**: List of 4 answer options
- **correctAnswerIndex**: Index of the correct answer (0-3)
- **explanation**: Optional explanation shown after answering

---

## 🎯 Step 2: Update Quiz Session

In the same `initializeSampleData()` method, update the quiz session details:

```dart
final defaultSession = QuizSession(
  id: 'session1',
  title: 'Your Quiz Title',
  description: 'Description of the quiz topic',
  questionIds: sampleQuestions.map((q) => q.id).toList(),
  timeLimit: null, // Set to seconds (e.g., 1800 for 30 min) or null for no limit
  isActive: true,
  createdAt: DateTime.now(),
);
```

### Quiz Session Fields:
- **id**: Unique session ID
- **title**: Displayed on home screen
- **description**: Brief description of quiz content
- **questionIds**: Automatically includes all questions you added
- **timeLimit**: Time in seconds or `null` for unlimited time
- **isActive**: Set to `true` to show the quiz

---

## 🗑️ Step 3: Clear Old Data (Important!)

Before building a new APK, you need to clear old quiz data to ensure users see the updated questions.

### Option A: Clear Data in Code (Recommended)
Add this temporary code in `lib/main.dart` inside the `main()` function, just before `runApp()`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  
  // TEMPORARY: Clear old data for new questions
  await Hive.box<Question>('questions').clear();
  await Hive.box<QuizSession>('quiz_sessions').clear();
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  // END TEMPORARY
  
  await StorageService.initializeSampleData();
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => NetworkService(),
      child: const MyApp(),
    ),
  );
}
```

**⚠️ IMPORTANT**: Remove the temporary clear code after the first app launch, then rebuild the APK again.

### Option B: Users Manually Clear Data
Users can clear app data manually:
- Android: Settings → Apps → SSQ → Storage → Clear Data

---

## 📦 Step 4: Build APK

### Build Release APK:
```bash
flutter build apk --release
```

The APK will be located at:
```
build/app/outputs/flutter-apk/app-release.apk
```

### Build Split APKs (smaller file size):
```bash
flutter build apk --split-per-abi
```

This creates separate APKs for different architectures in:
```
build/app/outputs/flutter-apk/
```

---

## 🔄 Workflow for Each Quiz Update

1. **Edit Questions**: Update `storage_service.dart` with new questions
2. **Update Quiz Info**: Change title and description in quiz session
3. **Clear Old Data**: Add temporary clear code in `main.dart`
4. **Build APK**: Run `flutter build apk --release`
5. **Test APK**: Install and test on a device
6. **Remove Clear Code**: Delete the temporary clear code from `main.dart`
7. **Rebuild APK**: Run `flutter build apk --release` again
8. **Distribute**: Send the final APK to users

---

## 📋 Example: Adding New Domain Questions

Let's say you want to create a "Flutter Development" quiz:

```dart
// In storage_service.dart - initializeSampleData()

final sampleQuestions = [
  Question(
    id: 'q1',
    questionText: 'What is Flutter?',
    options: [
      'A JavaScript framework',
      'A UI toolkit for building natively compiled applications',
      'A database system',
      'A backend framework'
    ],
    correctAnswerIndex: 1,
    explanation: 'Flutter is Google\'s UI toolkit for building beautiful, natively compiled applications.',
  ),
  Question(
    id: 'q2',
    questionText: 'Which language does Flutter use?',
    options: ['Java', 'Kotlin', 'Dart', 'Swift'],
    correctAnswerIndex: 2,
    explanation: 'Flutter uses Dart programming language developed by Google.',
  ),
  // Add 8 more questions...
];

final defaultSession = QuizSession(
  id: 'flutter_quiz_2026',
  title: 'Flutter Development Quiz',
  description: 'Test your Flutter knowledge - January 2026',
  questionIds: sampleQuestions.map((q) => q.id).toList(),
  timeLimit: 1800, // 30 minutes
  isActive: true,
  createdAt: DateTime.now(),
);
```

---

## 🎨 Tips

- **Question Count**: Aim for 10-20 questions per quiz
- **Option Length**: Keep options concise (under 50 characters)
- **Explanations**: Always provide helpful explanations
- **Time Limits**: 30-60 minutes is typical (1800-3600 seconds)
- **Testing**: Always test the quiz before distributing

---

## 🐛 Troubleshooting

### Old questions still showing after update?
- Users need to clear app data OR
- Add the temporary clear code and rebuild

### Build errors?
- Run `flutter clean`
- Run `flutter pub get`
- Try building again

### APK too large?
- Use `--split-per-abi` flag
- Remove unused assets
- Enable ProGuard (in `android/app/build.gradle`)

---

## 📁 Key Files

- **Questions & Quiz**: `lib/services/storage_service.dart`
- **App Entry**: `lib/main.dart`
- **Build Config**: `android/app/build.gradle`
- **App Info**: `pubspec.yaml`

---

For questions or issues, refer to the Flutter documentation: https://docs.flutter.dev/
