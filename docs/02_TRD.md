# 02 - Technical Requirements Document (TRD)

## Core Stack
* **Frontend Framework:** Flutter (Dart) - targeting Android devices and ios.
* **State Management:** Riverpod 2.6.x (with Code Generation).
* **Data Modeling:** Freezed & JsonSerializable.
* **Backend & Auth:** Firebase (Auth, Cloud Firestore, Cloud Storage).
* **Caching:** Flutter Cache Manager & Firestore Disk Persistence.

## Technical Constraints
* **Data Minimization:** Zero retention of non-essential Personally Identifiable Information (PII) to comply with Indian DPDP Act rules.
* **Access Control:** All content delivery requires an active, authenticated Firebase Auth UID session token.
* **Architecture Style:** Feature-First Clean Architecture structure inside the `lib/` directory.