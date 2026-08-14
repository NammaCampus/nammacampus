import 'package:flutter/material.dart';
import '../semester_selection_screen.dart';

/// SelectSemesterStep wrapping SemesterSelectionScreen within the onboarding PageView flow.
class SelectSemesterStep extends StatelessWidget {
  final PageController? pageController;

  const SelectSemesterStep({
    super.key,
    this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return SemesterSelectionScreen(pageController: pageController);
  }
}
