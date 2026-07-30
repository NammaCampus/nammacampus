# 03 - App Flow & User Journey

## Navigation Map
* `/splash` -> System initialization and session check.
* `/consent_gate` -> Mandatory legal age and privacy check (First launch only).
* `/login` -> Authentication gate.
* `/onboarding` -> University, Course, and Semester picker (New accounts only).
* `/home` -> Core grid of filtered academic subjects.
* `/pdf_viewer` -> Clean, dedicated document reader view.
* `/settings` -> Privacy center, consent withdrawal, and account deletion request.

## Core User Journey
1. Launch app -> Splash checks login state.
2. If unauthenticated -> Complete DPDP consent checkboxes -> Complete Google Sign-In.
3. Select "BCA" -> Select "Semester 3" -> Click Submit.
4. View "Home Screen" grid -> Click on "Mathematics" -> Click "Unit 1 Notes".
5. Open PDF Viewer -> Read file -> Click back button to return home.

## Edge States
* **Empty State:** If a subject has no notes uploaded, display: "No verified notes uploaded for this subject yet."