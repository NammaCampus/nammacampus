# NammaCampus System Architecture

## Overview
NammaCampus follows a **Feature-First Clean Architecture** pattern. This ensures that the codebase is modular, scalable, and easy to maintain by grouping logic by business features rather than just technical layers.

---

## 1. Directory Structure (`lib/`)

### `core/`
Contains shared infrastructure logic that is used across multiple features.
- `router/`: Centralized routing configuration (`app_router.dart`).
- `theme/`: Global styling, colors, and Material 3 definitions.
- `components/`: Generic UI widgets (buttons, text fields) used throughout the app.
- `constants/`: Global strings, assets paths, and hardcoded values.

### `features/`
Each directory represents a standalone business module.
Inside each feature, we follow a sub-layered structure:
- `domain/`: Business logic, data models (Freezed), and interfaces.
- `data/`: Data sources, repository implementations (Firebase/Firestore), and DTOs.
- `presentation/`: UI screens, widgets, and Riverpod controllers/notifiers.

**Current Features:**
- `auth`: Google Sign-In, Session Management, Welcome flow, and Consent Gate.
- `onboarding`: University, Course, and Semester selection.
- `home`: Main dashboard with subject grid.
- `subject`: Detailed view of subject units and notes.
- `pdf_viewer`: High-speed PDF streaming and caching.
- `profile`: User information, statistics, and profile editing.
- `settings`: Privacy center and legal compliance.
- `shell`: Persistent bottom navigation container.

---

## 2. Technical Stack

### State Management: Riverpod 3.x
- We use the **Code Generation** (`riverpod_generator`) approach.
- **Notifiers**: Used for complex state logic (e.g., Onboarding steps, Auth state).
- **Providers**: Used for simple data access or repository injection.

### Navigation: GoRouter
- Declarative routing with typed paths.
- Guards implemented for Auth state (e.g., redirecting to Login if session expires).

### Data Layer: Firebase
- **Authentication**: Google Sign-In and Firebase Auth.
- **Firestore**: NoSQL database for User Profiles and Document Metadata.
- **Cloud Storage**: Hosting for PDF syllabus and study materials.
- **Freezed**: Used for immutable data models and JSON serialization to ensure type safety.

---

## 3. Data Flow & Patterns

1. **Unidirectional Data Flow**:
   - UI triggers an action via a Notifier.
   - Notifier calls a Repository method.
   - Repository fetches data from Firebase.
   - Notifier updates the state.
   - UI rebuilds based on the new state.

2. **Repository Pattern**:
   - Repositories abstract the details of Firebase, making it easier to swap or mock for testing.

---

## 4. Legal & Compliance (DPDP Act)
- **Consent Gate**: A mandatory blocking UI that ensures users agree to privacy terms before data collection begins.
- **Data Minimization**: Only essential academic data (University/Course/Semester) is stored.
- **Right to Erasure**: Implemented via the Settings module to delete the Firebase user profile and Firestore document.
