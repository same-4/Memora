import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../models/memory_model.dart';
import '../providers/memory_provider.dart';
import '../widgets/custom_bottom_nav.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  void _showMemoryDetails(BuildContext context, MemoryModel memory) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              memory.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(memory.description.isEmpty
                ? 'No description available.'
                : memory.description),
            const SizedBox(height: 10),
            Text(
              'Location: ${memory.location}',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const CustomBottomNav(
        currentIndex: 3,
      ),

      body: Consumer<MemoryProvider>(
        builder: (_, provider, __) {
          final markers = provider.memories.where(
            (memory) => memory.latitude != 0 && memory.longitude != 0,
          );

          return FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(
                10.8505,
                76.2711,
              ),
              initialZoom: 7,
            ),

            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.memora.app',
              ),

              MarkerLayer(
                markers: markers.map((memory) {
                  return Marker(
                    point: LatLng(
                      memory.latitude,
                      memory.longitude,
                    ),

                    width: 50,
                    height: 50,

                    child: GestureDetector(
                      onTap: () => _showMemoryDetails(context, memory),
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}