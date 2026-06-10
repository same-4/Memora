import 'package:flutter/material.dart';

class MemoryCard extends StatelessWidget {

  final String title;
  final String location;
  final String imageUrl;

  const MemoryCard({
    super.key,
    required this.title,
    required this.location,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          ClipRRect(

            borderRadius:
                const BorderRadius.only(
              topLeft:
                  Radius.circular(20),
              topRight:
                  Radius.circular(20),
            ),

            child: imageUrl.isEmpty

                ? Container(
                    height: 150,
                    color:
                        Colors.grey.shade300,
                    child: const Center(
                      child: Icon(
                        Icons.image,
                        size: 40,
                      ),
                    ),
                  )

                : Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
          ),

          Padding(
            padding:
                const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [

                    const Icon(
                      Icons.location_on,
                      size: 14,
                    ),

                    const SizedBox(width: 4),

                    Text(location),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}