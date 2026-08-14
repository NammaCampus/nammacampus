/// Utility to normalize course display names to standardized course IDs and vice versa.
class CourseUtils {
  static const Map<String, String> _nameToIdMap = {
    'computer science & engineering': 'btech_cse',
    'computer science and engineering': 'btech_cse',
    'computer science': 'btech_cse',
    'cse': 'btech_cse',
    'cs': 'btech_cse',
    'electronics & communication engineering': 'btech_ece',
    'electronics and communication engineering': 'btech_ece',
    'electronics & communication': 'btech_ece',
    'ece': 'btech_ece',
    'ec': 'btech_ece',
    'mechanical engineering': 'btech_me',
    'mechanical': 'btech_me',
    'mech': 'btech_me',
    'me': 'btech_me',
    'civil engineering': 'btech_cv',
    'civil': 'btech_cv',
    'cv': 'btech_cv',
    'information science & engineering': 'btech_ise',
    'information science and engineering': 'btech_ise',
    'information science': 'btech_ise',
    'ise': 'btech_ise',
    'is': 'btech_ise',
  };

  static const Map<String, String> _idToNameMap = {
    'btech_cse': 'Computer Science & Engineering',
    'btech_ece': 'Electronics & Communication Engineering',
    'btech_me': 'Mechanical Engineering',
    'btech_cv': 'Civil Engineering',
    'btech_ise': 'Information Science & Engineering',
  };

  /// Normalizes a course name or string into a standardized courseId (e.g., 'btech_cse')
  static String normalizeCourseId(String? input) {
    if (input == null || input.trim().isEmpty) return '';
    final cleaned = input.toLowerCase().trim();
    if (_nameToIdMap.containsKey(cleaned)) {
      return _nameToIdMap[cleaned]!;
    }
    // Check partial matches
    for (final entry in _nameToIdMap.entries) {
      if (cleaned == entry.key) {
        return entry.value;
      }
    }
    for (final entry in _nameToIdMap.entries) {
      if (cleaned.contains(entry.key)) {
        return entry.value;
      }
    }
    // Fallback: sanitized slug
    return cleaned
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  /// Converts a courseId into its human-readable display name if available
  static String getDisplayName(String? input, {String fallback = ''}) {
    if (input == null || input.trim().isEmpty) return fallback;
    final key = input.toLowerCase().trim();
    if (_idToNameMap.containsKey(key)) {
      return _idToNameMap[key]!;
    }
    return input;
  }
}
