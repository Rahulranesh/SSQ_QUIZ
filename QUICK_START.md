# 📚 Offline Quiz App - Quick Start Guide

## 🎯 Overview
This is a Flutter mobile quiz application with mandatory offline mode enforcement. Users can only take quizzes when all network connections are disabled.

## 🚀 Quick Start

### 1️⃣ First Time Setup
```bash
# Navigate to project
cd /home/ranesh/Desktop/ssq/ssq

# Install dependencies
flutter pub get

# Generate code (Hive adapters)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### 2️⃣ Using the App

#### **As a User**
1. Launch the app
2. **Check network status** (displayed at top):
   - 🟢 Green = Offline (Ready to start quiz)
   - 🔴 Red = Online (Turn off networks)
3. If online, turn off:
   - Mobile Data
   - Wi-Fi
   - Hotspot
   - VPN (if active)
4. Select a quiz from available quizzes
5. Read instructions and click **"Start Quiz"**
6. Answer questions one by one
7. View results after completion

#### **As an Admin**
1. Click **"Admin Panel"** on home screen
2. Choose between two tabs:
   - **Questions**: Manage question bank
   - **Quiz Sessions**: Manage quiz configurations

**Managing Questions:**
- Click **"Add New Question"**
- Fill in:
  - Question text
  - 4 options (A, B, C, D)
  - Select correct answer (radio button)
  - Add explanation (optional)
- Click **"Save Question"**
- Edit: Click ✏️ icon
- Delete: Click 🗑️ icon

**Managing Quiz Sessions:**
- Click **"Create Quiz Session"**
- Fill in:
  - Title (e.g., "Math Quiz")
  - Description
  - Select questions to include
  - Time limit (optional)
- Click **"Save Quiz Session"**
- Toggle switch to activate/deactivate
- Edit: Click ✏️ icon
- Delete: Click 🗑️ icon

## 🎮 Features Walkthrough

### Network Enforcement
- App continuously monitors network status
- Quiz **cannot start** if internet is detected
- Quiz **auto-locks** if internet turns ON during quiz
- Network status shown with:
  - Icon (Wi-Fi ON/OFF)
  - Message
  - List of active connections

### Quiz Experience
- **One question at a time** - clean interface
- **Progress bar** - know where you are
- **Timer** - tracks total time
- **Select answer** - tap an option (A, B, C, D)
- **Navigation** - "Next Question" or "Submit Quiz"
- **No back button** - can't change previous answers
- **Exit protection** - confirmation dialog prevents accidental exits

### Result Screen
Shows:
- **Overall score** (e.g., 8/10)
- **Percentage** (e.g., 80%)
- **Grade** (A+, A, B, C, D, F)
- **Time taken** (e.g., 5m 23s)
- **Statistics**: Correct vs Wrong count
- **Answer review**: All questions with:
  - Your answer
  - Correct answer (if wrong)
  - Explanation
  - Color coding (green/red)

### Data Persistence
- All questions stored locally (Hive database)
- Results saved offline
- No internet needed after installation
- Pre-loaded with 10 sample questions

## 📝 Sample Questions Included

The app comes with 10 general knowledge questions:
1. Capital of France
2. Red Planet
3. Basic arithmetic
4. Shakespeare
5. Largest ocean
6. Web programming language
7. Chemical symbol for gold
8. World War II
9. Smallest prime number
10. Sahara Desert location

## 🔧 Common Tasks

### Add More Questions (Via App)
1. Open app → Admin Panel
2. Questions tab → Add New Question
3. Fill form → Save
4. Questions appear in quiz sessions

### Create New Quiz Session
1. Admin Panel → Quiz Sessions tab
2. Create Quiz Session
3. Set title, description
4. Select questions (checkboxes)
5. Optionally set time limit
6. Save

### Update Existing Quiz
1. Admin Panel
2. Edit question or session
3. Save changes
4. Changes reflect immediately for all users

### Reset App Data
```bash
# Uninstall and reinstall app
# OR delete app data from device settings
```

## 🎨 UI Elements Guide

### Color Coding
- 🟢 **Green**: Offline mode, Correct answers
- 🔴 **Red**: Online mode, Wrong answers
- 🔵 **Blue**: Information, Timer
- 🟠 **Orange**: Warnings, Grades

### Icons
- 📶 Wi-Fi: Network status
- ⏱️ Timer: Time tracking
- ✅ Check: Correct answer
- ❌ Cross: Wrong answer
- 🏆 Trophy: Score/Achievement
- 👤 Person: User mode
- 🔧 Settings: Admin mode

## ⚠️ Important Notes

### Network Detection
- App **DETECTS** network, doesn't disable it
- User must **manually turn off** networks
- Detection happens:
  - On app launch
  - On app resume
  - During quiz (real-time)
  - On question navigation

### Quiz Restrictions
- ✋ Cannot go back to previous questions
- 🚫 Cannot retake completed quizzes
- ⏸️ Cannot pause quiz (timer runs)
- 🔒 Auto-locks if internet detected

### Admin Responsibilities
- Admins manage all content
- Changes reflect immediately
- Distribute updated app to users
- Test questions before deploying

## 🐛 Troubleshooting

### "Network Detected" even when offline
1. Check airplane mode is ON
2. Verify Wi-Fi is OFF (not just disconnected)
3. Turn off mobile data
4. Disable VPN if active
5. Restart app

### Questions not appearing
1. Go to Admin Panel
2. Check Questions tab has data
3. Create quiz session with questions
4. Activate the session (toggle switch)

### Build errors
```bash
flutter clean
flutter pub get
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

### App crashes on launch
1. Check Flutter version: `flutter --version`
2. Ensure SDK ≥ 3.9
3. Reinstall dependencies: `flutter pub get`
4. Check device logs: `flutter logs`

## 📱 Testing Guide

### Test Network Detection
1. Start app with Wi-Fi ON → Should show red
2. Turn Wi-Fi OFF → Should turn green
3. Start quiz (when green)
4. During quiz, turn Wi-Fi ON → Should lock quiz

### Test Quiz Flow
1. Ensure offline
2. Start quiz
3. Answer all questions
4. Verify result screen shows:
   - Correct score
   - All answers reviewed
   - Explanations visible

### Test Admin Functions
1. Add 2-3 questions
2. Create quiz session with those questions
3. Activate session
4. Take quiz as user
5. Verify questions appear correctly

## 🎓 Learning Resources

### Flutter Basics
- [Flutter Documentation](https://docs.flutter.dev)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

### Packages Used
- [connectivity_plus](https://pub.dev/packages/connectivity_plus) - Network detection
- [hive](https://pub.dev/packages/hive) - Local database
- [provider](https://pub.dev/packages/provider) - State management

## 💡 Tips & Best Practices

### For Users
- Turn off ALL network connections before starting
- Read questions carefully
- Review results to learn from mistakes
- Don't rush - no time pressure (unless set by admin)

### For Admins
- Write clear, unambiguous questions
- Provide helpful explanations
- Test questions before deployment
- Keep options similar length
- Avoid "trick" questions
- Group related questions in sessions

### For Developers
- Keep models simple and serializable
- Use Hive for fast local storage
- Provider for reactive UI updates
- Test on real devices (not just emulator)

## 🔄 Update Workflow

### Admin Updates Questions
1. Open app → Admin Panel
2. Add/edit/delete questions
3. Update quiz sessions
4. No rebuild needed (local changes)

### Developer Updates App
1. Make code changes
2. Test thoroughly
3. Build release: `flutter build apk`
4. Distribute APK to users
5. Users install update

## 📊 Project Statistics

- **Files**: ~15 Dart files
- **Models**: 4 (Question, QuizSession, QuizAnswer, QuizResult)
- **Services**: 2 (Network, Storage)
- **Screens**: 4 (Home, Admin, Quiz, Result)
- **Dependencies**: 6 main packages
- **Sample Data**: 10 questions included

## ✅ Final Checklist

Before distributing to users:
- [ ] All dependencies installed
- [ ] Hive adapters generated
- [ ] App runs without errors
- [ ] Network detection works
- [ ] Sample questions loaded
- [ ] Admin panel accessible
- [ ] Quiz flow tested
- [ ] Results display correctly
- [ ] Re-attempt prevention works
- [ ] Android permissions set

---

**Ready to use!** 🎉

Run `flutter run` and start testing your offline quiz application!
