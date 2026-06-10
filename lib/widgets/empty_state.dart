import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {

  final String title;

  const EmptyState({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [

          Icon(
            Icons.photo_album_outlined,
            size: 80,
            color: Colors.grey.shade400,
          ),

          const SizedBox(height: 15),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}