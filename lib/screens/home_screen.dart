import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../providers/memory_provider.dart';

import '../widgets/search_bar_widget.dart';
import '../widgets/memory_timeline.dart';
import '../widgets/favorite_places.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/memory_image.dart';
import 'memory_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final searchController =
      TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  final List<String> recentSearches = [];
  bool showSearchHistory = false;

  void _addRecentSearch(String term) {
    final query = term.trim();
    if (query.isEmpty) return;
    setState(() {
      recentSearches.remove(query);
      recentSearches.insert(0, query);
      if (recentSearches.length > 5) {
        recentSearches.removeLast();
      }
      showSearchHistory = false;
    });
  }

@override
void initState() {
  super.initState();
  searchFocusNode.addListener(() {
    setState(() {
      showSearchHistory = searchFocusNode.hasFocus;
    });
  });

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      Provider.of<MemoryProvider>(
        context,
        listen: false,
      ).loadMemories(user.uid);
    }
  });
}

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    return Scaffold(

      bottomNavigationBar:
          const CustomBottomNav(
        currentIndex: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(

          child: Column(
            children: [

              // Header
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                  24,
                ),

                decoration:
                    const BoxDecoration(
                  color:
                      Color(0xFF556246),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Hey",
                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Text(
                      user?.displayName ??
                          "Buddy",

                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontSize: 32,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.all(
                  20,
                ),

                child: Column(
                  children: [

                    SearchBarWidget(
                      controller: searchController,
                      focusNode: searchFocusNode,
                      onTap: () {
                        setState(() {
                          showSearchHistory = true;
                        });
                      },
                      onSubmitted: (query) {
                        _addRecentSearch(query);
                      },
                    ),

                    if (showSearchHistory)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(top: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Recent Searches",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (recentSearches.isEmpty)
                              const Text(
                                "No recent searches yet.",
                                style: TextStyle(color: Colors.grey),
                              )
                            else
                              ...recentSearches.map(
                                (search) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: const Icon(
                                    Icons.history,
                                    size: 20,
                                  ),
                                  title: Text(search),
                                  onTap: () {
                                    setState(() {
                                      searchController.text = search;
                                      showSearchHistory = false;
                                    });
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),

                    const SizedBox(
                      height: 25,
                    ),

                    const Align(
                      alignment:
                          Alignment
                              .centerLeft,

                      child: Text(
                        "RECENT MEMORIES",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Consumer<MemoryProvider>(
                      builder: (_, provider, __) {
                        if (provider.memories.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Text(
                                "No memories yet",
                              ),
                            ),
                          );
                        }

                        final recentMemories = [...provider.memories]
                          ..sort((a, b) => b.date.compareTo(a.date));

                        return SizedBox(
                          height: 90,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: recentMemories.length > 10
                                ? 10
                                : recentMemories.length,
                            itemBuilder: (_, index) {
                              final memory = recentMemories[index];

                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MemoryDetailsScreen(
                                            memory: memory,
                                          ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    right: 10,
                                  ),
                                  width: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: MemoryPhoto(
                                      memory.imageUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),

                    const SizedBox(
                      height: 25,
                    ),

                    Consumer<MemoryProvider>(
                      builder: (_, provider, __) {
                        final timelineMemories = [...provider.memories]
                          ..sort((a, b) => b.date.compareTo(a.date));
                        return MemoryTimeline(
                          memories: timelineMemories.take(5).toList(),
                        );
                      },
                    ),

                    const SizedBox(
                      height: 25,
                    ),

                    const FavoritePlaces(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}