import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/consent_gate_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/phone_verification_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/home/presentation/all_subjects_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/pdf_viewer/presentation/pdf_viewer_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import '../../features/subject/presentation/subject_details_screen.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(authStateChangesProvider, (previous, next) => notifyListeners());
    _ref.listen(currentUserProfileProvider, (previous, next) => notifyListeners());
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final routerNotifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: routerNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final authAsync = ref.read(authStateChangesProvider);
      final profileAsync = ref.read(currentUserProfileProvider);

      final isSplash = state.matchedLocation == '/splash';
      final isWelcome = state.matchedLocation == '/welcome';
      final isConsentGate = state.matchedLocation == '/consent_gate';
      final isLoggingIn = state.matchedLocation == '/login';
      final isOnboarding = state.matchedLocation == '/onboarding';

      // 1. Initial loading state (handled by /splash)
      if (authAsync.isLoading) {
        return isSplash ? null : '/splash';
      }

      final user = authAsync.valueOrNull;

      // 2. If user is NOT logged in -> redirect to /welcome flow
      if (user == null) {
        if (isWelcome || isConsentGate || isLoggingIn) {
          return null;
        }
        return '/welcome';
      }

      // 3. User IS logged in: evaluate user profile and universityId
      final profile = profileAsync.valueOrNull;
      final hasUniversity =
          profile != null && (profile.universityId?.trim().isNotEmpty ?? false);

      // If profile is loading but user is already on /onboarding, stay on /onboarding
      if (profileAsync.isLoading && profile == null) {
        if (isOnboarding) {
          return null;
        }
        return isSplash ? null : '/splash';
      }

      // If user is authenticated but universityId is null or missing -> strictly return /onboarding
      if (!hasUniversity) {
        if (isOnboarding) {
          return null;
        }
        return '/onboarding';
      }

      // 4. If user is authenticated AND has a universityId -> redirect to /home if on auth/onboarding/splash flow
      if (hasUniversity) {
        if (isSplash || isWelcome || isConsentGate || isLoggingIn || isOnboarding) {
          return '/home';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (BuildContext context, GoRouterState state) =>
            const WelcomeScreen(),
      ),
      GoRoute(
        path: '/consent_gate',
        builder: (BuildContext context, GoRouterState state) =>
            const ConsentGateScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (BuildContext context, GoRouterState state) =>
            const OnboardingScreen(),
      ),

      // Persistent App Shell with StatefulShellRoute.indexedStack
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home (/home)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),

          // Branch 1: Profile (/profile)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: '/all-subjects',
        builder: (BuildContext context, GoRouterState state) =>
            const AllSubjectsScreen(),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (BuildContext context, GoRouterState state) =>
            const EditProfileScreen(),
      ),
      GoRoute(
        path: '/subject/:subjectCode',
        builder: (BuildContext context, GoRouterState state) {
          final rawParam = state.pathParameters['subjectCode'] ?? '';
          final subjectCode = Uri.decodeComponent(rawParam);
          return SubjectDetailsScreen(subjectCode: subjectCode);
        },
      ),
      GoRoute(
        path: '/pdf-viewer',
        builder: (BuildContext context, GoRouterState state) {
          final queryUrl = state.uri.queryParameters['url'] ??
              state.uri.queryParameters['pdfUrl'] ??
              state.uri.queryParameters['fileUrl'];
          final queryTitle = state.uri.queryParameters['title'] ??
              state.uri.queryParameters['documentTitle'];

          if (queryUrl != null && queryUrl.isNotEmpty) {
            return PdfViewerScreen(
              pdfUrl: queryUrl,
              title: queryTitle ?? 'Academic Document',
            );
          }

          if (state.extra is Map<String, dynamic>) {
            final map = state.extra as Map<String, dynamic>;
            final url = (map['url'] as String?) ??
                (map['pdfUrl'] as String?) ??
                (map['fileUrl'] as String?) ??
                (map['cdnUrl'] as String?) ??
                '';
            final title = (map['title'] as String?) ??
                (map['documentTitle'] as String?) ??
                'Academic Document';
            return PdfViewerScreen(pdfUrl: url, title: title);
          } else if (state.extra is String) {
            return PdfViewerScreen(pdfUrl: state.extra as String);
          }

          return const PdfViewerScreen(pdfUrl: '', title: 'Academic Document');
        },
      ),
      GoRoute(
        path: '/viewer',
        builder: (BuildContext context, GoRouterState state) {
          final queryUrl = state.uri.queryParameters['url'] ??
              state.uri.queryParameters['pdfUrl'] ??
              state.uri.queryParameters['fileUrl'];
          final queryTitle = state.uri.queryParameters['title'] ??
              state.uri.queryParameters['documentTitle'];

          if (queryUrl != null && queryUrl.isNotEmpty) {
            return PdfViewerScreen(
              pdfUrl: queryUrl,
              title: queryTitle ?? 'Academic Document',
            );
          }

          if (state.extra is Map<String, dynamic>) {
            final map = state.extra as Map<String, dynamic>;
            final title = (map['title'] as String?) ?? 'Academic Document';
            final url = (map['url'] as String?) ??
                (map['pdfUrl'] as String?) ??
                (map['fileUrl'] as String?) ??
                (map['cdnUrl'] as String?) ??
                '';
            return PdfViewerScreen(pdfUrl: url, title: title);
          }
          return const PdfViewerScreen(pdfUrl: '', title: 'Academic Document');
        },
      ),
      GoRoute(
        path: '/pdf_viewer',
        builder: (BuildContext context, GoRouterState state) {
          final queryUrl = state.uri.queryParameters['url'] ??
              state.uri.queryParameters['pdfUrl'];
          final queryTitle = state.uri.queryParameters['title'] ??
              state.uri.queryParameters['documentTitle'];

          if (queryUrl != null && queryUrl.isNotEmpty) {
            return PdfViewerScreen(
              pdfUrl: queryUrl,
              title: queryTitle ?? 'Academic Document',
            );
          }

          if (state.extra is Map<String, dynamic>) {
            final map = state.extra as Map<String, dynamic>;
            final pdfUrl = (map['pdfUrl'] as String?) ??
                (map['url'] as String?) ??
                (map['fileUrl'] as String?) ??
                '';
            final title = (map['title'] as String?) ?? 'Academic Document';
            return PdfViewerScreen(pdfUrl: pdfUrl, title: title);
          } else if (state.extra is String) {
            final pdfUrl = state.extra as String;
            return PdfViewerScreen(pdfUrl: pdfUrl);
          }
          return const PdfViewerScreen(pdfUrl: '');
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (BuildContext context, GoRouterState state) =>
            const SettingsScreen(),
      ),
      GoRoute(
        path: '/phone-verification',
        builder: (BuildContext context, GoRouterState state) {
          final redirectPath = state.uri.queryParameters['redirect'];
          return PhoneVerificationScreen(redirectPath: redirectPath);
        },
      ),
    ],
  );
});
