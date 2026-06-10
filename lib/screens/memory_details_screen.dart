import 'package:flutter/material.dart';

import '../models/memory_model.dart';
import '../widgets/memory_image.dart';

class MemoryDetailsScreen
    extends StatelessWidget {

  final MemoryModel memory;

  const MemoryDetailsScreen({
    super.key,
    required this.memory,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(),

      body: ListView(

        children: [

          Container(
            color: Colors.black,
            height: 320,
            width: double.infinity,
            child: Center(
              child: MemoryPhoto(
                memory.imageUrl,
                fit: BoxFit.contain,
                width: double.infinity,
                height: 320,
              ),
            ),
          ),

          Padding(

            padding:
                const EdgeInsets.all(
                    20),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  memory.title,
                  style:
                      const TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(
                  memory.location,
                ),

                if (memory.people.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'People: ${memory.people}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                Text(
                  memory.description,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}