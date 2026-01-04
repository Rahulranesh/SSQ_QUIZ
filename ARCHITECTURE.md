# 🏛️ Application Architecture & Flow

## 📊 System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      Flutter Application                     │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                   Presentation Layer                   │  │
│  │  ┌─────────────┐  ┌──────────────┐  ┌─────────────┐  │  │
│  │  │ HomeScreen  │  │ AdminPanel   │  │ QuizScreen  │  │  │
│  │  │  - Network  │  │  - Questions │  │  - Timer    │  │  │
│  │  │  - Sessions │  │  - Sessions  │  │  - Progress │  │  │
│  │  └─────────────┘  └──────────────┘  └─────────────┘  │  │
│  │         │                 │                 │          │  │
│  │         └─────────────────┴─────────────────┘          │  │
│  │                          │                              │  │
│  │                  ┌───────▼────────┐                     │  │
│  │                  │ ResultScreen   │                     │  │
│  │                  │  - Score       │                     │  │
│  │                  │  - Review      │                     │  │
│  │                  └────────────────┘                     │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                  State Management (Provider)           │  │
│  │  ┌──────────────────────────────────────────────────┐ │  │
│  │  │         NetworkService (ChangeNotifier)          │ │  │
│  │  │  - Connectivity monitoring                       │ │  │
│  │  │  - Real-time network status                      │ │  │
│  │  │  - Connection type detection                     │ │  │
│  │  └──────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                    Business Logic                      │  │
│  │  ┌──────────────────────────────────────────────────┐ │  │
│  │  │              StorageService                      │ │  │
│  │  │  - Question CRUD operations                      │ │  │
│  │  │  - Quiz session management                       │ │  │
│  │  │  - Result storage                                │ │  │
│  │  │  - Sample data initialization                    │ │  │
│  │  └──────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                    Data Layer                          │  │
│  │  ┌──────────────────────────────────────────────────┐ │  │
│  │  │              Hive Local Database                 │ │  │
│  │  │  ┌─────────────────────────────────────────────┐ │ │  │
│  │  │  │ Box<Question>      - question.g.dart       │ │ │  │
│  │  │  │ Box<QuizSession>   - quiz_session.g.dart   │ │ │  │
│  │  │  │ Box<QuizResult>    - quiz_result.g.dart    │ │ │  │
│  │  │  └─────────────────────────────────────────────┘ │ │  │
│  │  │  ┌─────────────────────────────────────────────┐ │ │  │
│  │  │  │ SharedPreferences                           │ │ │  │
│  │  │  │  - Current session                          │ │ │  │
│  │  │  │  - Completion status                        │ │ │  │
│  │  │  └─────────────────────────────────────────────┘ │ │  │
│  │  └──────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────┘  │
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                External Dependencies                   │  │
│  │  ┌──────────────────────────────────────────────────┐ │  │
│  │  │  connectivity_plus → Network Detection          │ │  │
│  │  │  hive_flutter     → Local Storage               │ │  │
│  │  │  provider          → State Management            │ │  │
│  │  │  path_provider     → File System Access          │ │  │
│  │  └──────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## 🔄 Application Flow

### 1. App Launch Flow
```
main() 
  ↓
Initialize Hive
  ↓
Load Sample Data (if first time)
  ↓
Initialize NetworkService (Provider)
  ↓
Navigate to HomeScreen
  ↓
Display Network Status
  ↓
List Active Quiz Sessions
```

### 2. User Quiz Flow
```
HomeScreen
  ↓
Check Network Status
  ↓
[If ONLINE] → Block Access + Show Warning
  ↓
[If OFFLINE] → Allow Quiz Start
  ↓
Show Instructions Dialog
  ↓
User Accepts → Navigate to QuizScreen
  ↓
Load Questions for Session
  ↓
Start Timer
  ↓
Display Question 1
  ↓
Monitor Network (Background)
  ↓
[If Network ON] → Lock Quiz + Exit
  ↓
[If Network OFF] → Continue
  ↓
User Selects Answer
  ↓
Save Answer + Move to Next
  ↓
Repeat for All Questions
  ↓
Calculate Score
  ↓
Save Result to Hive
  ↓
Mark Session as Completed
  ↓
Navigate to ResultScreen
  ↓
Display Score + Review
```

### 3. Admin Flow
```
HomeScreen
  ↓
Click "Admin Panel"
  ↓
Navigate to AdminPanelScreen
  ↓
Select Tab (Questions / Sessions)
  ↓
[Questions Tab]
  ↓
  View All Questions
  ↓
  Add/Edit/Delete Question
  ↓
  Save to Hive
  ↓
[Sessions Tab]
  ↓
  View All Quiz Sessions
  ↓
  Create/Edit/Delete Session
  ↓
  Select Questions for Session
  ↓
  Activate/Deactivate
  ↓
  Save to Hive
  ↓
Return to HomeScreen
  ↓
Changes Reflect Immediately
```

## 📁 File Structure & Responsibilities

```
lib/
├── main.dart                          # App entry point
│   ├── Initialize Hive
│   ├── Load sample data
│   ├── Setup Provider
│   └── Define app theme
│
├── models/                            # Data Models
│   ├── question.dart                  # Question entity
│   │   ├── id: String
│   │   ├── questionText: String
│   │   ├── options: List<String>
│   │   ├── correctAnswerIndex: int
│   │   └── explanation: String?
│   │
│   ├── quiz_session.dart              # Quiz session entity
│   │   ├── id: String
│   │   ├── title: String
│   │   ├── description: String
│   │   ├── questionIds: List<String>
│   │   ├── timeLimit: int?
│   │   └── isActive: bool
│   │
│   ├── quiz_answer.dart               # User answer entity
│   │   ├── questionId: String
│   │   ├── selectedAnswerIndex: int
│   │   ├── isCorrect: bool
│   │   └── answeredAt: DateTime
│   │
│   └── quiz_result.dart               # Quiz result entity
│       ├── id: String
│       ├── quizSessionId: String
│       ├── answers: List<QuizAnswer>
│       ├── totalQuestions: int
│       ├── correctAnswers: int
│       ├── completedAt: DateTime
│       └── timeTaken: int?
│
├── services/                          # Business Logic
│   ├── network_service.dart           # Network detection
│   │   ├── checkConnectivity()
│   │   ├── getNetworkStatusMessage()
│   │   ├── getActiveConnections()
│   │   └── Stream updates
│   │
│   └── storage_service.dart           # Data persistence
│       ├── init()                     # Initialize Hive
│       ├── Question operations
│       │   ├── addQuestion()
│       │   ├── updateQuestion()
│       │   ├── deleteQuestion()
│       │   └── getAllQuestions()
│       ├── QuizSession operations
│       │   ├── addQuizSession()
│       │   ├── updateQuizSession()
│       │   ├── deleteQuizSession()
│       │   └── getActiveQuizSessions()
│       ├── QuizResult operations
│       │   ├── saveQuizResult()
│       │   └── getResultsForSession()
│       └── initializeSampleData()
│
└── screens/                           # UI Screens
    ├── home_screen.dart               # Main screen
    │   ├── Network status card
    │   ├── Available quizzes list
    │   ├── Admin panel access
    │   └── Quiz start logic
    │
    ├── admin_panel_screen.dart        # Admin interface
    │   ├── TabBar (Questions/Sessions)
    │   ├── QuestionFormScreen
    │   │   ├── Question text field
    │   │   ├── 4 option fields
    │   │   ├── Correct answer selection
    │   │   └── Explanation field
    │   └── QuizSessionFormScreen
    │       ├── Title & description
    │       ├── Question selection
    │       ├── Time limit setting
    │       └── Active status toggle
    │
    ├── quiz_screen.dart               # Quiz taking
    │   ├── Progress indicator
    │   ├── Question display
    │   ├── Option selection (A,B,C,D)
    │   ├── Timer display
    │   ├── Next/Submit button
    │   ├── Network monitoring
    │   └── Back button override
    │
    └── result_screen.dart             # Results display
        ├── Score card
        ├── Statistics (correct/wrong/time/grade)
        ├── Answer review list
        ├── Explanations
        └── Home button
```

## 🔌 Data Flow Diagrams

### Question Creation Flow
```
Admin clicks "Add Question"
          ↓
QuestionFormScreen opens
          ↓
Admin fills form:
  - Question text
  - 4 options
  - Correct answer (radio)
  - Explanation
          ↓
Validates input
          ↓
Creates Question object
          ↓
StorageService.addQuestion()
          ↓
Hive saves to Box<Question>
          ↓
Returns to admin panel
          ↓
Refreshes question list
```

### Quiz Session Creation Flow
```
Admin clicks "Create Quiz Session"
          ↓
QuizSessionFormScreen opens
          ↓
Loads all questions from Hive
          ↓
Admin fills form:
  - Title
  - Description
  - Selects questions (checkboxes)
  - Sets time limit (optional)
          ↓
Validates selection
          ↓
Creates QuizSession object
          ↓
StorageService.addQuizSession()
          ↓
Hive saves to Box<QuizSession>
          ↓
Returns to admin panel
          ↓
Session appears in user home screen
```

### Network Status Flow
```
App starts
    ↓
NetworkService initialized
    ↓
connectivity_plus package
    ↓
Check current connection
    ↓
Stream.listen() for changes
    ↓
    ├→ Mobile Data detected
    ├→ Wi-Fi detected
    ├→ Ethernet detected
    ├→ VPN detected
    └→ None (OFFLINE)
    ↓
Update isOnline flag
    ↓
notifyListeners()
    ↓
UI rebuilds (Consumer)
    ↓
Display appropriate status
    ↓
Enable/Disable quiz start
```

### Quiz Attempt Flow
```
User clicks "Start Quiz"
          ↓
Final network check
          ↓
[If ONLINE] → Show error + Return
          ↓
[If OFFLINE] → Continue
          ↓
Show instructions dialog
          ↓
Load questions by IDs
          ↓
Navigate to QuizScreen
          ↓
WidgetsBindingObserver added
          ↓
Start timer (1 sec interval)
          ↓
Display question 1
          ↓
┌─────────────────┐
│ For each Q:     │
│   User selects  │
│   Click next    │
│   Save answer   │
│   Check network │
│   Increment idx │
└─────────────────┘
          ↓
All questions answered
          ↓
Stop timer
          ↓
Calculate:
  - Total correct
  - Score percentage
  - Grade
          ↓
Create QuizResult
          ↓
Save to Hive
          ↓
Mark session completed
          ↓
Navigate to ResultScreen
          ↓
Display results
```

## 🔐 Network Monitoring Points

```
Point 1: App Launch
  → main.dart: NetworkService initialized
  → Real-time listener starts

Point 2: Home Screen
  → Consumer<NetworkService>
  → Displays current status
  → Enables/disables quiz buttons

Point 3: Quiz Start
  → Final connectivity check
  → Blocks if online

Point 4: During Quiz
  → Consumer in QuizScreen
  → Continuous monitoring
  → Auto-lock if network detected

Point 5: App Resume
  → WidgetsBindingObserver
  → didChangeAppLifecycleState
  → Recheck network status

Point 6: Question Navigation
  → Before moving to next question
  → Verify still offline
```

## 🎯 Key Design Patterns

### 1. Repository Pattern
```
StorageService acts as repository
  ↓
Abstracts data source (Hive)
  ↓
Provides clean API
  ↓
Screens don't know about Hive
```

### 2. Observer Pattern
```
NetworkService extends ChangeNotifier
  ↓
Screens use Consumer<NetworkService>
  ↓
Automatic UI updates on changes
```

### 3. Singleton Pattern
```
StorageService has static methods
  ↓
Single source of truth
  ↓
No multiple instances
```

### 4. Builder Pattern
```
Question.fromJson()
QuizSession.fromJson()
  ↓
Flexible object creation
  ↓
JSON serialization/deserialization
```

## 📊 State Management

```
Global State (Provider):
  └─ NetworkService
      ├─ isOnline: bool
      ├─ connectionStatus: List<ConnectivityResult>
      └─ notifies all listeners on change

Local State (StatefulWidget):
  ├─ HomeScreen
  │   └─ List of quiz sessions
  ├─ AdminPanel
  │   ├─ List of questions
  │   └─ List of sessions
  ├─ QuizScreen
  │   ├─ Current question index
  │   ├─ Selected answer
  │   ├─ Timer value
  │   └─ Answers list
  └─ ResultScreen
      └─ Stateless (receives data)
```

## 🗄️ Data Storage Strategy

```
Hive Boxes (Permanent):
  ├─ questions
  ├─ quiz_sessions
  └─ quiz_results

SharedPreferences (Settings):
  ├─ current_quiz_session
  └─ has_completed_quiz_{sessionId}

In-Memory (Temporary):
  ├─ Current quiz answers
  ├─ Timer state
  └─ Network status
```

This architecture ensures:
- ✅ Separation of concerns
- ✅ Testability
- ✅ Maintainability
- ✅ Scalability
- ✅ Offline-first capability
