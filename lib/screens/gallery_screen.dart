import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/memory_provider.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/memory_image.dart';
import 'add_memory_screen.dart';
import 'memory_details_screen.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Memory Gallery"),
      ),

      bottomNavigationBar: const CustomBottomNav(
        currentIndex: 1,
      ),

      body: Consumer<MemoryProvider>(
        builder: (_, provider, __) {
          if (provider.memories.isEmpty) {
            return const Center(
              child: Text(
                "No Memories Yet",
              ),
            );
          }

          final sortedMemories = [...provider.memories]
            ..sort((a, b) => b.date.compareTo(a.date));

          return GridView.builder(
            padding: const EdgeInsets.all(12),

            itemCount: sortedMemories.length,

            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),

            itemBuilder: (_, index) {
              final memory = sortedMemories[index];

              return GestureDetector(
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: MemoryPhoto(
                    memory.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddMemoryScreen(),
            ),
          );
        },
      ),
    );
  }
}
