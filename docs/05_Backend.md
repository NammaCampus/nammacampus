# 05 - Backend Schema & Data Models

## Cloud Firestore Collections

### Collection: `users`
* `uid` (String, Document ID)
* `email` (String)
* `universityId` (String)
* `courseId` (String)
* `semester` (Number)
* `consentGivenAt` (Timestamp)
* `analyticsConsent` (Boolean)

### Collection: `universities`
* `universityId` (String, Document ID)
* `name` (String)
* `courses` (Array of Strings)

### Collection: `documents`
* `docId` (String, Document ID)
* `universityId` (String)
* `courseId` (String)
* `semester` (Number)
* `subject` (String)
* `title` (String)
* `pdfUrl` (String - Cloud Storage Path or CDN URL)
* `updatedAt` (Timestamp)

## Security Rules Logic
* `users` collection: Users can only read and write to their own document matching their `request.auth.uid`.
* `universities` & `documents` collections: Public read-only access allowed for all authenticated users. Strict write access denied globally (Admin console uploads only).