# 03 - App Flow & User Journey

## Navigation Map
* `/splash` -> System initialization and session check.
* `/welcome` -> Entry screen with "Get Started" and Login options.
* `/consent_gate` -> Mandatory legal age and privacy check.
* `/login` -> Authentication gate (Google Sign-In).
* `/phone-verification` -> Optional/Requirement for specific account types.
* `/onboarding` -> University, Course, and Semester picker (New accounts).
* `/home` -> Core grid of filtered academic subjects (Tab 1).
* `/profile` -> User profile and academic summary (Tab 2).
* `/edit-profile` -> Update user details.
* `/subject/:subjectCode` -> Details and units for a specific subject.
* `/pdf-viewer` -> Clean, dedicated document reader view.
* `/settings` -> Privacy center and account management.

## Core User Journey
1. **Launch**: Splash checks auth state.
2. **Welcome**: If new, user lands on Welcome screen -> Navigates to Consent Gate.
3. **Auth**: Completes DPDP consent -> Logs in via Google.
4. **Onboarding**: Selects University, Course, and Semester.
5. **Home**: Browses subject grid -> Clicks a subject (e.g., "Mathematics").
6. **Viewer**: Selects a document unit -> Opens high-speed PDF viewer.
7. **Return**: Uses back button or persistent navigation bar to return to Home or Profile.

## Edge States
* **Empty State:** If a subject has no notes uploaded, display: "No verified notes uploaded for this subject yet."