import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../models/memory_model.dart';
import 'memory_card.dart';

class MemoryGrid extends StatelessWidget {

  final List<MemoryModel> memories;

  const MemoryGrid({
    super.key,
    required this.memories,
  });

  @override
  Widget build(BuildContext context) {

    return MasonryGridView.count(

      crossAxisCount: 2,

      itemCount: memories.length,

      crossAxisSpacing: 10,

      mainAxisSpacing: 10,

      itemBuilder: (context, index) {

        final memory =
            memories[index];

        return MemoryCard(
          title: memory.title,
          location: memory.location,
          imageUrl: memory.imageUrl,
        );
      },
    );
  }
}