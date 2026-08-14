import 'package:flutter/material.dart';
import 'steps/select_university_step.dart';

/// UniversitySelectionScreen delegating to SelectUniversityStep for standalone or embedded usage.
class UniversitySelectionScreen extends StatelessWidget {
  final PageController? pageController;

  const UniversitySelectionScreen({
    super.key,
    this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return SelectUniversityStep(pageController: pageController);
  }
}
