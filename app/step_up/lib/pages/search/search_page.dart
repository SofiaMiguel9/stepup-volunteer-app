import 'package:flutter/material.dart';

/// Main search page
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // Text controller for keyword/location search.
  final TextEditingController _searchController = TextEditingController(
    text: 'Matosinhos',
  );

  // For the "Event Type" dropdown.
  final List<String> _eventTypes = [
    'All',
    'Healthcare and Elderly Care',
    'Education and Youth Support',
    'Community Services and Welfare',
    'Emergency and Public Safety',
    'Environment and Animal Welfare',
    'Arts, Culture, and Religious',
  ];
  String? _selectedEventType = 'All';

  final List<Map<String, String>> results1 = [
    {
      'imageUrl':
          'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?auto=format&fit=crop&w=800',
      'title': 'Paw Shelter',
      'subtitle': 'Environment and Animal Welfare',
      'address': 'Rua Brito Reis, 341',
    },
    {
      'imageUrl':
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=800',
      'title': 'Elder Care',
      'subtitle': 'Healthcare and Elderly Care',
      'address': 'Rua Reis Brito, 41',
    },
  ];

  final List<Map<String, String>> results2 = [
    {
      'imageUrl':
          'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?auto=format&fit=crop&w=800',
      'title': 'Youth Center',
      'subtitle': 'Education and Youth Support',
      'address': 'Avenida da Liberdade, 123',
    },
    {
      'imageUrl':
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=800',
      'title': 'Community Care',
      'subtitle': 'Community Services and Welfare',
      'address': 'Praça do Município, 77',
    },
  ];

  // Combined master list and filtered list.
  late List<Map<String, String>> _masterList;
  List<Map<String, String>> _filteredResults = [];

  @override
  void initState() {
    super.initState();
    // Combine both results arrays.
    _masterList = [...results1, ...results2];
    // Initially, show all results.
    _filteredResults = List.from(_masterList);
  }

  /// Applies the filters for event type and search keyword.
  void _applyFilters() {
    setState(() {
      // Filter by event type.
      List<Map<String, String>> tempList =
          _masterList.where((item) {
            if (_selectedEventType == null ||
                _selectedEventType == 'All' ||
                _selectedEventType!.isEmpty) {
              return true;
            }
            final subtitle = item['subtitle'] ?? '';
            return subtitle.toLowerCase().contains(
              _selectedEventType!.toLowerCase(),
            );
          }).toList();

      // Then filter by keyword (in title or address).
      final keyword = _searchController.text.trim().toLowerCase();
      if (keyword.isNotEmpty) {
        tempList =
            tempList.where((item) {
              final title = item['title']?.toLowerCase() ?? '';
              final address = item['address']?.toLowerCase() ?? '';
              return title.contains(keyword) || address.contains(keyword);
            }).toList();
      }
      _filteredResults = tempList;
    });
    debugPrint(
      'Filters applied: Event Type: $_selectedEventType, Keyword: ${_searchController.text}',
    );
  }

  /// Build the search bar widget.
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 50,
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  _applyFilters();
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Enter keyword or location',
                ),
                style: const TextStyle(color: Colors.black),
              ),
            ),
            IconButton(
              onPressed: () {
              },
              icon: const Icon(Icons.edit, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  /// Build the filter section (dropdown and Filter button).
  Widget _buildFilterSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            value: _selectedEventType,
            onChanged: (value) {
              setState(() {
                _selectedEventType = value;
              });
              _applyFilters(); // Apply filters immediately after selection.
            },
            items:
                _eventTypes.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
            decoration: InputDecoration(
              labelText: 'Event Type',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build the results list.
  Widget _buildResultsList() {
    return Expanded(
      child: ListView.builder(
        itemCount: _filteredResults.length,
        itemBuilder: (context, index) {
          final item = _filteredResults[index];
          return LargeImageCard(
            imageUrl: item['imageUrl'] ?? '',
            title: item['title'] ?? '',
            subtitle: item['subtitle'] ?? '',
            address: item['address'] ?? '',
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search'), centerTitle: true),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Index for the Search page.
        onTap: (index) {
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            _buildFilterSection(),
            _buildResultsList(),
          ],
        ),
      ),
    );
  }
}

/// A card widget with a big image, title, subtitle, address, and an "Apply" button.
class LargeImageCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String address;

  const LargeImageCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Big image at the top.
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                imageUrl,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 180,
                    child: Center(child: Icon(Icons.error)),
                  );
                },
              ),
            ),
            // Text info + Apply button.
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text(address, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                      },
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
