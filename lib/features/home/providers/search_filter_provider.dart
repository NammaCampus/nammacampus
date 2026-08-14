import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the active search query text input on the Home screen
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Holds the currently selected category filter (defaults to 'All')
final selectedFilterProvider = StateProvider<String>((ref) => 'All');
