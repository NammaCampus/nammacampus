import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/data/auth_repository.dart';

final selectedUniversityProvider =
    StateProvider.autoDispose<String?>((ref) => null);
final selectedCourseProvider =
    StateProvider.autoDispose<String?>((ref) => null);
final selectedSemesterProvider =
    StateProvider.autoDispose<int?>((ref) => null);

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _isLoading = false;

  static const List<String> _universities = [
    'Davanagere University',
    'Karnataka University Dharwad',
  ];

  static const List<String> _courses = [
    'BA',
    'BCA',
    'BSC',
    'B.Com',
  ];

  static const List<int> _semesters = [1, 2, 3, 4, 5, 6, 7, 8];

  Future<void> _handleCompleteProfile() async {
    final university = ref.read(selectedUniversityProvider);
    final course = ref.read(selectedCourseProvider);
    final semester = ref.read(selectedSemesterProvider);

    if (university == null || course == null || semester == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select all required options.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.updateUserAcademicProfile(
        university,
        course,
        semester,
      );
      ref.invalidate(currentUserProfileProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update profile: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedUniversity = ref.watch(selectedUniversityProvider);
    final selectedCourse = ref.watch(selectedCourseProvider);
    final selectedSemester = ref.watch(selectedSemesterProvider);

    final isButtonEnabled = selectedUniversity != null &&
        selectedCourse != null &&
        selectedSemester != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Academic Onboarding'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Select Your Academic Details',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Help us customize your study materials and syllabus.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 32),
              DropdownButtonFormField<String>(
                initialValue: selectedUniversity,
                decoration: const InputDecoration(
                  labelText: 'University',
                  border: OutlineInputBorder(),
                ),
                hint: const Text('Select University'),
                items: _universities
                    .map((uni) => DropdownMenuItem(
                          value: uni,
                          child: Text(uni),
                        ))
                    .toList(),
                onChanged: (value) {
                  ref.read(selectedUniversityProvider.notifier).state = value;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: selectedCourse,
                decoration: const InputDecoration(
                  labelText: 'Course',
                  border: OutlineInputBorder(),
                ),
                hint: const Text('Select Course'),
                items: _courses
                    .map((course) => DropdownMenuItem(
                          value: course,
                          child: Text(course),
                        ))
                    .toList(),
                onChanged: (value) {
                  ref.read(selectedCourseProvider.notifier).state = value;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                initialValue: selectedSemester,
                decoration: const InputDecoration(
                  labelText: 'Semester',
                  border: OutlineInputBorder(),
                ),
                hint: const Text('Select Semester'),
                items: _semesters
                    .map((sem) => DropdownMenuItem(
                          value: sem,
                          child: Text('Semester $sem'),
                        ))
                    .toList(),
                onChanged: (value) {
                  ref.read(selectedSemesterProvider.notifier).state = value;
                },
              ),
              const Spacer(),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                ElevatedButton(
                  onPressed: isButtonEnabled ? _handleCompleteProfile : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Complete Profile',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
