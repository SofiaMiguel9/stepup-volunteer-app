import 'package:flutter/material.dart';

/// Business logic for the search functionality.
class SearchModel extends ChangeNotifier {
  /// The full list of results.
  final List<Map<String, String>> masterList;

  /// The filtered list based on the current filters.
  List<Map<String, String>> filteredResults;

  // Private fields for search query and selected event type.
  String _searchQuery = '';
  String _selectedEventType = 'All';

  /// List of event types for the dropdown.
  final List<String> eventTypes = [
    'All',
    'Healthcare and Elderly Care',
    'Education and Youth Support',
    'Community Services and Welfare',
    'Emergency and Public Safety',
    'Environment and Animal Welfare',
    'Arts, Culture, and Religious',
  ];

  SearchModel({required this.masterList})
      : filteredResults = List.from(masterList);

  String get searchQuery => _searchQuery;
  String get selectedEventType => _selectedEventType;

  /// Update the search query and reapply filters.
  void updateSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  /// Update the selected event type and reapply filters.
  void updateSelectedEventType(String type) {
    _selectedEventType = type;
    _applyFilters();
  }

  /// Applies filtering on [masterList] based on [_selectedEventType] and [_searchQuery].
  void _applyFilters() {
    List<Map<String, String>> tempList = masterList.where((item) {
      if (_selectedEventType == 'All' || _selectedEventType.isEmpty) {
        return true;
      }
      final subtitle = item['subtitle'] ?? '';
      return subtitle.toLowerCase().contains(_selectedEventType.toLowerCase());
    }).toList();

    final keyword = _searchQuery.trim().toLowerCase();
    if (keyword.isNotEmpty) {
      tempList = tempList.where((item) {
        final title = item['title']?.toLowerCase() ?? '';
        final address = item['address']?.toLowerCase() ?? '';
        return title.contains(keyword) || address.contains(keyword);
      }).toList();
    }

    filteredResults = tempList;
    notifyListeners();
  }
}
