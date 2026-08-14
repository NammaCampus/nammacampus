import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/course_utils.dart';
import '../../../core/widgets/searchable_university_picker.dart';
import '../../../data/providers/data_providers.dart';
import '../../../domain/models/university_model.dart';

/// EditProfileScreen allowing users to update their profile using strict database-driven University and Course selection.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _displayNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _semesterController;

  UniversityModel? _selectedUniversity;
  String? _selectedCourse;

  bool _isInitialized = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _displayNameController = TextEditingController();
    _phoneController = TextEditingController();
    _semesterController = TextEditingController();
    _displayNameController.addListener(_onNameChanged);
  }

  void _onNameChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _displayNameController.removeListener(_onNameChanged);
    _displayNameController.dispose();
    _phoneController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  void _populateData() {
    if (_isInitialized) return;

    final userProfile = ref.read(userProfileStreamProvider).valueOrNull;
    final universities = ref.read(universitiesProvider).valueOrNull;

    if (userProfile != null && universities != null) {
      _displayNameController.text = userProfile.displayName ?? '';
      _phoneController.text = userProfile.phone ?? userProfile.phoneNumber ?? '';
      _selectedCourse = userProfile.course?.isNotEmpty == true
          ? userProfile.course
          : CourseUtils.getDisplayName(userProfile.courseId);
      _semesterController.text =
          userProfile.semester != null ? userProfile.semester.toString() : '';

      if (userProfile.universityId != null) {
        _selectedUniversity = universities.firstWhere(
          (u) =>
              u.id == userProfile.universityId ||
              u.universityId == userProfile.universityId,
          orElse: () => const UniversityModel(),
        );
        if (_selectedUniversity?.id.isEmpty == true &&
            _selectedUniversity?.universityId.isEmpty == true) {
          _selectedUniversity = null;
        }
      }

      if (_selectedUniversity != null && _selectedCourse != null) {
        if (!_selectedUniversity!.courses.contains(_selectedCourse)) {
          _selectedCourse = _selectedUniversity!.courses.isNotEmpty
              ? _selectedUniversity!.courses.first
              : null;
        }
      }

      _isInitialized = true;
    }
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedUniversity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a valid university'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_selectedCourse == null || _selectedCourse!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a valid course'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final currentUser = ref.read(userProfileStreamProvider).valueOrNull;
      if (currentUser == null) {
        throw Exception('User profile not available');
      }

      final parsedSemester = int.tryParse(_semesterController.text.trim());
      final targetUniId = _selectedUniversity!.id.isNotEmpty
          ? _selectedUniversity!.id
          : _selectedUniversity!.universityId;

      final enteredName = _displayNameController.text.trim();
      final enteredPhone = _phoneController.text.trim();
      final targetCourseId = CourseUtils.normalizeCourseId(_selectedCourse);

      final updatedUser = currentUser.copyWith(
        displayName: enteredName.isNotEmpty ? enteredName : currentUser.displayName,
        universityId: targetUniId,
        course: _selectedCourse,
        courseId: targetCourseId,
        semester: parsedSemester,
        phone: enteredPhone,
        phoneNumber: enteredPhone,
        dpdpConsentTimestamp: enteredPhone.isNotEmpty
            ? (currentUser.dpdpConsentTimestamp ?? DateTime.now())
            : null,
      );

      await ref.read(userRepositoryProvider).saveUserProfile(updatedUser);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully'),
            backgroundColor: AppColors.primary,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update profile: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(userProfileStreamProvider, (previous, next) {
      if (!_isInitialized && next.valueOrNull != null) {
        _populateData();
        setState(() {});
      }
    });

    ref.listen(universitiesProvider, (previous, next) {
      if (!_isInitialized && next.valueOrNull != null) {
        _populateData();
        setState(() {});
      }
    });

    if (!_isInitialized) {
      _populateData();
    }

    final availableCourses = _selectedUniversity?.courses ?? [];
    final hasName = _displayNameController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Edit Profile',
          style: AppTypography.screenTitle.copyWith(
            fontSize: 20,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                  vertical: AppSpacing.screenTop,
                ),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Name Input (Optional with suggestion)
                      Row(
                        children: [
                          _buildLabel('Full Name'),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '(Optional)',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.supportingText.copyWith(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.small),
                      TextFormField(
                        controller: _displayNameController,
                        style: AppTypography.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        decoration: _buildInputDecoration(
                          hintText: 'Enter your full name',
                          icon: Icons.person_outline,
                        ).copyWith(
                          helperText: hasName
                              ? null
                              : '💡 Suggestion: Adding your name helps personalize your profile.',
                          helperStyle: hasName
                              ? null
                              : AppTypography.supportingText.copyWith(
                                  fontSize: 12,
                                  color: AppColors.primary,
                                ),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.defaultSpacing),

                      // Mobile Number Input (DPDP Compliant)
                      Row(
                        children: [
                          _buildLabel('Mobile Number'),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '(Optional - For Recovery)',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.supportingText.copyWith(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.small),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: AppTypography.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) return null;
                          if (val.trim().length != 10) {
                            return 'Please enter a valid 10-digit mobile number';
                          }
                          return null;
                        },
                        decoration: _buildInputDecoration(
                          hintText: '9876543210',
                          icon: Icons.phone_iphone_rounded,
                        ).copyWith(
                          prefixText: '+91  ',
                          prefixStyle: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          counterText: '',
                        ),
                      ),

                      const SizedBox(height: AppSpacing.defaultSpacing),

                      // Searchable University Picker
                      _buildLabel('University / College'),
                      const SizedBox(height: AppSpacing.small),
                      SearchableUniversityPicker(
                        key: ValueKey(
                          _selectedUniversity?.id ??
                              _selectedUniversity?.universityId ??
                              'picker_$_isInitialized',
                        ),
                        selectedUniversity: _selectedUniversity,
                        initialUniversityId: ref
                            .read(userProfileStreamProvider)
                            .valueOrNull
                            ?.universityId,
                        onSelected: (UniversityModel university) {
                          setState(() {
                            _selectedUniversity = university;
                            if (university.courses.isNotEmpty) {
                              _selectedCourse = university.courses.first;
                            } else {
                              _selectedCourse = null;
                            }
                          });
                        },
                      ),

                      const SizedBox(height: AppSpacing.defaultSpacing),

                      // Strict Course Dropdown populated by selected UniversityModel.courses
                      _buildLabel('Course / Degree'),
                      const SizedBox(height: AppSpacing.small),
                      DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: availableCourses.contains(_selectedCourse)
                            ? _selectedCourse
                            : (availableCourses.isNotEmpty
                                ? availableCourses.first
                                : null),
                        style: AppTypography.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        decoration: _buildInputDecoration(
                          hintText: _selectedUniversity == null
                              ? 'Select university first'
                              : 'Select your course',
                          icon: Icons.school_outlined,
                        ),
                        items: availableCourses.map((course) {
                          return DropdownMenuItem<String>(
                            value: course,
                            child: Text(
                              course,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.body.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          );
                        }).toList(),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'Please select a course';
                          }
                          return null;
                        },
                        onChanged: (String? newCourse) {
                          setState(() {
                            _selectedCourse = newCourse;
                          });
                        },
                      ),

                      const SizedBox(height: AppSpacing.defaultSpacing),

                      // Semester Input
                      _buildLabel('Semester'),
                      const SizedBox(height: AppSpacing.small),
                      TextFormField(
                        controller: _semesterController,
                        keyboardType: TextInputType.number,
                        style: AppTypography.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'Please enter your semester';
                          }
                          final sem = int.tryParse(val.trim());
                          if (sem == null || sem < 1 || sem > 10) {
                            return 'Enter a valid semester between 1 and 10';
                          }
                          return null;
                        },
                        decoration: _buildInputDecoration(
                          hintText: 'Enter semester number (1 - 10)',
                          icon: Icons.grid_view_rounded,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.defaultSpacing),
                    ],
                  ),
                ),
              ),
            ),

            // Pinned Bottom Save Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
                vertical: AppSpacing.defaultSpacing,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveChanges,
                  style: ElevatedButton.styleFrom(
                    elevation: 2,
                    backgroundColor: AppColors.primary,
                    shape: const RoundedRectangleBorder(
                      borderRadius: AppRadius.pillRadius,
                    ),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Save Changes',
                          style: AppTypography.button.copyWith(
                            color: AppColors.surface,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: AppTypography.body.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  InputDecoration _buildInputDecoration({
    required String hintText,
    required IconData icon,
  }) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 20),
      hintText: hintText,
      hintStyle: AppTypography.supportingText.copyWith(
        color: AppColors.textSecondary,
      ),
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.defaultSpacing,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: BorderSide(
          color: AppColors.border.withAlpha(150),
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: BorderSide(
          color: AppColors.border.withAlpha(150),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1,
        ),
      ),
    );
  }
}
