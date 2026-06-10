import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Map<String, dynamic>> getLocation() async {
    // Check if location service is enabled
    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception(
        "Location services are disabled. Please enable GPS.",
      );
    }

    // Check permission
    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission =
          await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception(
        "Location permission denied.",
      );
    }

    if (permission ==
        LocationPermission.deniedForever) {
      throw Exception(
        "Location permission permanently denied. Enable it from Settings.",
      );
    }

    // Get current location
    Position position =
        await Geolocator.getCurrentPosition(
      desiredAccuracy:
          LocationAccuracy.high,
    );

    return {
      "latitude": position.latitude,
      "longitude": position.longitude,
      "location": "Current Location",
    };
  }
}