import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/memory_provider.dart';
import '../widgets/memory_image.dart';
import 'memory_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";
  final List<String> recentSearches = [];

  void _saveQuery(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;

    if (recentSearches.contains(trimmed)) {
      recentSearches.remove(trimmed);
    }
    recentSearches.insert(0, trimmed);
    if (recentSearches.length > 5) {
      recentSearches.removeLast();
    }
  }

  @override
  Widget build(BuildContext context) {

    final memories =
        Provider.of<MemoryProvider>(context)
            .memories;

    final results = memories.where((m) {

      return m.title
              .toLowerCase()
              .contains(
                query.toLowerCase(),
              ) ||
          m.location
              .toLowerCase()
              .contains(
                query.toLowerCase(),
              );

    }).toList();

    final recentPlaces = [
      ...{for (final memory in memories
            .where((m) => m.location.isNotEmpty)
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date)))
        memory.location}
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Search Memories",
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search memories...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          setState(() {
                            _saveQuery(query);
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
              onSubmitted: (value) {
                setState(() {
                  query = value;
                  _saveQuery(value);
                });
              },
            ),
          ),

          if (query.isEmpty) ...[
            if (recentSearches.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Searches',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: recentSearches
                          .map(
                            (search) => ActionChip(
                              label: Text(search),
                              onPressed: () {
                                setState(() {
                                  query = search;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            if (recentPlaces.isNotEmpty) ...[
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Places',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: recentPlaces
                          .map(
                            (place) => ActionChip(
                              label: Text(place),
                              onPressed: () {
                                setState(() {
                                  query = place;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
          ],

          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Text(
                      query.isEmpty
                          ? 'Start typing to search memories'
                          : 'No memories found for "$query"',
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (_, index) {
                      final memory = results[index];

                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: MemoryPhoto(
                            memory.imageUrl,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(memory.title),
                        subtitle: Text(memory.location),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MemoryDetailsScreen(
                                memory: memory,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}