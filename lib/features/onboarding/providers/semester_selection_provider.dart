import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Riverpod StateProvider holding the currently selected semester number (1 - 8).
/// Defaults to null until the user makes a selection.
final selectedSemesterProvider = StateProvider<int?>((ref) => null);
