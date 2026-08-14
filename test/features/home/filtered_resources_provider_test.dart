import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nammacampus/domain/models/resource_category.dart';
import 'package:nammacampus/domain/models/resource_model.dart';
import 'package:nammacampus/features/home/providers/filtered_resources_provider.dart';
import 'package:nammacampus/features/home/providers/resource_providers.dart';
import 'package:nammacampus/features/home/providers/search_filter_provider.dart';

void main() {
  group('filteredResourcesProvider Tests', () {
    final mockResources = [
      ResourceModel(
        id: '1',
        title: 'DBMS Module 1 - ER Diagrams',
        subjectName: 'Database Management Systems',
        subjectCode: 'CS501',
        category: ResourceCategory.note,
        fileUrl: 'https://example.com/dbms1.pdf',
        sizeInBytes: 1024 * 500,
        uploadedAt: DateTime(2026, 1, 1),
      ),
      ResourceModel(
        id: '2',
        title: 'OS 2025 Solved Question Paper',
        subjectName: 'Operating Systems',
        subjectCode: 'CS502',
        category: ResourceCategory.pyq,
        fileUrl: 'https://example.com/os_pyq.pdf',
        sizeInBytes: 1024 * 1024,
        uploadedAt: DateTime(2026, 1, 2),
      ),
      ResourceModel(
        id: '3',
        title: 'Computer Networks Syllabus 2026',
        subjectName: 'Computer Networks',
        subjectCode: 'CS503',
        category: ResourceCategory.syllabus,
        fileUrl: 'https://example.com/cn_syl.pdf',
        sizeInBytes: 1024 * 200,
        uploadedAt: DateTime(2026, 1, 3),
      ),
    ];

    test('returns all resources when search query is empty and filter is All', () async {
      final container = ProviderContainer(
        overrides: [
          universityResourcesProvider.overrideWith(
            (ref) => Stream.value(mockResources),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(universityResourcesProvider.future);

      final results = container.read(filteredResourcesProvider);
      expect(results.length, equals(3));
    });

    test('filters resources correctly by search query (case-insensitive title & subject)', () async {
      final container = ProviderContainer(
        overrides: [
          universityResourcesProvider.overrideWith(
            (ref) => Stream.value(mockResources),
          ),
          searchQueryProvider.overrideWith((ref) => 'dbms'),
        ],
      );
      addTearDown(container.dispose);

      await container.read(universityResourcesProvider.future);

      final results = container.read(filteredResourcesProvider);
      expect(results.length, equals(1));
      expect(results.first.title, contains('DBMS'));
    });

    test('filters resources correctly by category filter', () async {
      final container = ProviderContainer(
        overrides: [
          universityResourcesProvider.overrideWith(
            (ref) => Stream.value(mockResources),
          ),
          selectedFilterProvider.overrideWith((ref) => 'Previous Year Papers'),
        ],
      );
      addTearDown(container.dispose);

      await container.read(universityResourcesProvider.future);

      final results = container.read(filteredResourcesProvider);
      expect(results.length, equals(1));
      expect(results.first.category, equals(ResourceCategory.pyq));
    });

    test('filters resources by combined search query and category filter', () async {
      final container = ProviderContainer(
        overrides: [
          universityResourcesProvider.overrideWith(
            (ref) => Stream.value(mockResources),
          ),
          searchQueryProvider.overrideWith((ref) => 'Operating'),
          selectedFilterProvider.overrideWith((ref) => 'Notes'),
        ],
      );
      addTearDown(container.dispose);

      await container.read(universityResourcesProvider.future);

      final results = container.read(filteredResourcesProvider);
      expect(results.isEmpty, isTrue);
    });
  });
}
