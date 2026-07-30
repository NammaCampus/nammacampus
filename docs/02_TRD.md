# 02 - Technical Requirements Document (TRD)

## Core Stack
* **Frontend Framework:** Flutter (Dart) - targeting Android devices and ios.
* **State Management:** Riverpod 3 (Strict unidirectional data flow).
* **Data Modeling:** Freezed (For immutable data classes and serialization).
* **Backend & Auth:** Firebase (Auth, Cloud Firestore, Cloud Storage).

## Technical Constraints
* **Data Minimization:** Zero retention of non-essential Personally Identifiable Information (PII) to comply with Indian DPDP Act rules.
* **Access Control:** All content delivery requires an active, authenticated Firebase Auth UID session token.
* **Architecture Style:** Feature-First Clean Architecture structure inside the `lib/` directory.