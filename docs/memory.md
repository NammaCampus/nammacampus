# Memory Management & Caching Strategy

## Overview
NammaCampus is designed to be high-performance and data-efficient, catering to students who may have limited data plans or unstable connections. We employ multiple layers of caching to minimize network overhead and reduce latency.

---

## 1. Firestore Persistence
Offline persistence is enabled in `main.dart` to allow the app to function even when the user is offline.
- **Implementation**: `FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: true);`
- **Benefit**: Redundant reads of user profiles and document metadata are avoided, saving Firebase quota and improving speed.

## 2. PDF Document Caching
To ensure that academic notes and syllabus files load instantly after the first view, we use a custom caching mechanism.
- **Library**: `flutter_cached_pdfview` & `flutter_cache_manager`.
- **Cache Duration**: Documents are cached for **30 days** by default (`maxAgeCacheObject: Duration(days: 30)`).
- **Custom Manager**: `PdfCacheManager` (in `lib/core/cache/pdf_cache_manager.dart`) limits the number of cached PDFs to **10** to prevent the app's storage footprint from growing indefinitely.

## 3. Image & Assets
- **Asset Optimization**: Local assets are kept minimal.
- **Network Images**: (Planned) Use `cached_network_image` for any external branding or profile photos.

## 4. State Memory
- **Riverpod Providers**: We use `AutoDispose` (via `riverpod_generator`) for most providers to ensure that memory used by screens is released when the user navigates away.
- **Garbage Collection**: By maintaining immutable state with `Freezed`, we help the Dart VM efficiently manage memory allocations and deallocations.
