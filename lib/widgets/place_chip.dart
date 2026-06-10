import 'package:flutter/material.dart';

class PlaceChip extends StatelessWidget {

  final String place;

  const PlaceChip({
    super.key,
    required this.place,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF556246),
        borderRadius:
            BorderRadius.circular(30),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          const Icon(
            Icons.location_on,
            size: 15,
            color: Colors.white,
          ),

          const SizedBox(width: 5),

          Text(
            place,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}